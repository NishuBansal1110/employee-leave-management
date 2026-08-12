package com.lms;

import org.apache.catalina.WebResourceRoot;
import org.apache.catalina.core.StandardContext;
import org.apache.catalina.startup.Tomcat;
import org.apache.catalina.webresources.DirResourceSet;
import org.apache.catalina.webresources.StandardRoot;

import java.io.File;

public class Main {
    public static void main(String[] args) throws Exception {
        String webappDirLocation = "src/main/webapp/";
        Tomcat tomcat = new Tomcat();

        // Use a temporary folder within the workspace
        File tempDir = new File("tomcat-temp");
        if (!tempDir.exists()) {
            tempDir.mkdirs();
        }
        tomcat.setBaseDir(tempDir.getAbsolutePath());

        // Set port
        String webPort = System.getenv("PORT");
        if (webPort == null || webPort.isEmpty()) {
            webPort = "8080";
        }
        tomcat.setPort(Integer.parseInt(webPort));

        // Add webapp
        StandardContext ctx = (StandardContext) tomcat.addWebapp("", new File(webappDirLocation).getAbsolutePath());
        System.out.println("Configuring app with basedir: " + new File(webappDirLocation).getAbsolutePath());

        // Ensure class loader can locate classes and JSTL
        ctx.setParentClassLoader(Thread.currentThread().getContextClassLoader());

        // Declare targets for annotation scanning
        File additionWebInfClasses = new File("target/classes");
        if (additionWebInfClasses.exists()) {
            WebResourceRoot resources = new StandardRoot(ctx);
            resources.addPreResources(new DirResourceSet(resources, "/WEB-INF/classes",
                    additionWebInfClasses.getAbsolutePath(), "/"));
            ctx.setResources(resources);
        }

        // Initialize default connector
        tomcat.getConnector();

        tomcat.start();
        System.out.println("Tomcat started successfully on port " + webPort);
        tomcat.getServer().await();
    }
}
