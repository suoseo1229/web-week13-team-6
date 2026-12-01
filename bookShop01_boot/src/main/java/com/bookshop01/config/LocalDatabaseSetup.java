package com.bookshop01.config;

import java.awt.Color;
import java.awt.Font;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.imageio.ImageIO;
import javax.sql.DataSource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.support.EncodedResource;
import org.springframework.jdbc.datasource.init.ScriptUtils;
import org.springframework.stereotype.Component;

/** Local practice setup. Existing shopping schemas are never modified. */
@Component
@ConditionalOnProperty(name = "bookshop.local-setup.enabled", havingValue = "true")
public class LocalDatabaseSetup implements ApplicationRunner {
    private static final Logger log = LoggerFactory.getLogger(LocalDatabaseSetup.class);
    private final DataSource dataSource;
    @Value("${bookshop.image-repo-path}")
    private String imageRepo;

    public LocalDatabaseSetup(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    @Override
    public void run(ApplicationArguments args) throws Exception {
        try (Connection connection = dataSource.getConnection();
             Statement statement = connection.createStatement()) {
            int count;
            try (ResultSet rows = statement.executeQuery("SELECT COUNT(*) FROM user_tables WHERE table_name IN "
                    + "('T_SHOPPING_GOODS','T_GOODS_DETAIL_IMAGE','T_SHOPPING_MEMBER',"
                    + "'T_SHOPPING_CART','T_SHOPPING_ORDER')")) {
                rows.next();
                count = rows.getInt(1);
            }
            if (count == 5) {
                log.info("Shopping tables already exist; local database setup skipped.");
                return;
            }
            if (count != 0) {
                throw new IllegalStateException("Shopping schema is incomplete (" + count
                        + "/5 tables). Existing tables were preserved. Review db/local/schema.sql.");
            }
            // Preflight privileges and sequence conflicts before Oracle's auto-committing DDL.
            try (ResultSet rows = statement.executeQuery("SELECT COUNT(*) FROM session_privs "
                    + "WHERE privilege IN ('CREATE TABLE','CREATE SEQUENCE')")) {
                rows.next();
                if (rows.getInt(1) != 2) {
                    throw new IllegalStateException("Local setup needs CREATE TABLE and CREATE SEQUENCE privileges.");
                }
            }
            try (ResultSet rows = statement.executeQuery("SELECT COUNT(*) FROM user_objects WHERE object_name IN "
                    + "('SEQ_GOODS_ID','SEQ_IMAGE_ID','SEQ_ORDER_ID','ORDER_SEQ_NUM',"
                    + "'T_SHOPPING_GOODS','T_GOODS_DETAIL_IMAGE','T_SHOPPING_MEMBER',"
                    + "'T_SHOPPING_CART','T_SHOPPING_ORDER')")) {
                rows.next();
                if (rows.getInt(1) != 0) {
                    throw new IllegalStateException("Existing object names conflict with local setup; no changes made.");
                }
            }
            createSampleCovers();
            log.warn("Creating missing local shopping schema and DEMO data (not textbook data).");
            executeScript(connection, "db/local/schema.sql");
            connection.setAutoCommit(false);
            try {
                executeScript(connection, "db/local/data.sql");
                connection.commit();
            } catch (Exception error) {
                connection.rollback();
                throw error;
            }
            log.info("LOCAL SHOPPING SETUP COMPLETE: demo lee/1212, admin/1212; 3 demonstration books.");
        }
    }

    private void executeScript(Connection connection, String resource) throws Exception {
        ScriptUtils.executeSqlScript(connection,
                new EncodedResource(new ClassPathResource(resource), "UTF-8"));
    }

    private void createSampleCovers() throws Exception {
        Color[] colors = {new Color(36, 65, 100), new Color(35, 90, 75), new Color(100, 60, 90)};
        for (int i = 1; i <= 3; i++) {
            Path folder = Path.of(imageRepo, Integer.toString(9000 + i));
            Files.createDirectories(folder);
            Path target = folder.resolve("local-sample.png");
            if (Files.exists(target)) continue;
            BufferedImage cover = new BufferedImage(360, 480, BufferedImage.TYPE_INT_RGB);
            Graphics2D graphics = cover.createGraphics();
            try {
                graphics.setColor(colors[i - 1]);
                graphics.fillRect(0, 0, 360, 480);
                graphics.setColor(Color.WHITE);
                graphics.setFont(new Font(Font.SANS_SERIF, Font.BOLD, 30));
                graphics.drawString("LOCAL SAMPLE", 40, 100);
                graphics.setFont(new Font(Font.SANS_SERIF, Font.BOLD, 100));
                graphics.drawString(Integer.toString(i), 40, 250);
                graphics.setFont(new Font(Font.SANS_SERIF, Font.PLAIN, 20));
                graphics.drawString("BookShop / Demo", 40, 420);
            } finally {
                graphics.dispose();
            }
            if (!ImageIO.write(cover, "png", target.toFile())) {
                throw new IllegalStateException("PNG writer not available");
            }
        }
    }
}
