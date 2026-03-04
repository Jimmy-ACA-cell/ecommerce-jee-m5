package com.ecommerce.config;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/**
 * DatabaseConnection
 * Clase para base de datos MySQL
 */

public class DatabaseConnection {
    /* instance */
    private static DatabaseConnection intance;
    /* url */
    private static String url;
    /* user */
    private static String user;
    /* password */
    private static String password;
    /* driver */
    private String driver;


    /**
     * constructor
     */
    private DatabaseConnection(){
        loadProperties();
        loadDriver();

    }
    /**
     * loadProperties
     * carga las propiedades del database.properties
     */
    private void loadProperties(){
        try (InputStream input = getClass()
                .getClassLoader()
                .getResourceAsStream("database.properties")){

            if (input == null){
                throw new RuntimeException("No se encontró el archivo database.properties");
            }

            Properties props = new Properties();
            props.load(input);

            this.url = props.getProperty("db.url");
            this.user = props.getProperty("db.user");
            this.password = props.getProperty("db.password");
            this.driver = props.getProperty("db.driver");

        } catch (IOException e) {
            throw new RuntimeException("Error cargando database.properties");
        }
    }

    /**
     * loadDriver
     * Carga driver MySQL
     */
    private void loadDriver(){
        try {
            Class.forName(driver);

        } catch (Exception e) {
            throw new RuntimeException("No se pudo cargar el driver");
        }
    }

    /**
     * Genera única instancia del objeto de conexión
     * patron singleton
     * @return
     */
    public static synchronized DatabaseConnection getInstance(){
        if (intance == null){
            intance = new DatabaseConnection();
        }
        return intance;
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url,user,password);
    }
}