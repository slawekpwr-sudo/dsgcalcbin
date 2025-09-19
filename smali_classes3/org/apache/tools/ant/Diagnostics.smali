.class public final Lorg/apache/tools/ant/Diagnostics;
.super Ljava/lang/Object;
.source "Diagnostics.java"


# static fields
.field private static final BIG_DRIFT_LIMIT:I = 0x2710

.field protected static final ERROR_PROPERTY_ACCESS_BLOCKED:Ljava/lang/String; = "Access to this property blocked by a security manager"

.field private static final KILOBYTE:I = 0x400

.field private static final MINUTES_PER_HOUR:I = 0x3c

.field private static final SECONDS_PER_MILLISECOND:I = 0x3e8

.field private static final SECONDS_PER_MINUTE:I = 0x3c

.field private static final TEST_CLASS:Ljava/lang/String; = "org.apache.tools.ant.taskdefs.optional.Test"

.field private static final TEST_FILE_SIZE:I = 0x20

.field static synthetic array$Ljava$lang$String:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$Main:Ljava/lang/Class;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 105
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static doReport(Ljava/io/PrintStream;)V
    .locals 3

    const-string v0, "------- Ant diagnostics report -------"

    .line 267
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 268
    invoke-static {}, Lorg/apache/tools/ant/Main;->getAntVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const-string v0, "Implementation Version"

    .line 269
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 271
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "core tasks     : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    sget-object v1, Lorg/apache/tools/ant/Diagnostics;->class$org$apache$tools$ant$Main:Ljava/lang/Class;

    if-nez v1, :cond_0

    const-string v1, "org.apache.tools.ant.Main"

    invoke-static {v1}, Lorg/apache/tools/ant/Diagnostics;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/Diagnostics;->class$org$apache$tools$ant$Main:Ljava/lang/Class;

    :cond_0
    invoke-static {v1}, Lorg/apache/tools/ant/Diagnostics;->getImplementationVersion(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :try_start_0
    const-string v0, "org.apache.tools.ant.taskdefs.optional.Test"

    .line 275
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 276
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "optional tasks : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->getImplementationVersion(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 279
    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->ignoreThrowable(Ljava/lang/Throwable;)V

    const-string v0, "optional tasks : not available"

    .line 280
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_0
    const-string v0, "ANT PROPERTIES"

    .line 283
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 284
    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReportAntProperties(Ljava/io/PrintStream;)V

    const-string v0, "ANT_HOME/lib jar listing"

    .line 286
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 287
    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReportAntHomeLibraries(Ljava/io/PrintStream;)V

    const-string v0, "USER_HOME/.ant/lib jar listing"

    .line 289
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 290
    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReportUserHomeLibraries(Ljava/io/PrintStream;)V

    const-string v0, "Tasks availability"

    .line 292
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 293
    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReportTasksAvailability(Ljava/io/PrintStream;)V

    const-string v0, "org.apache.env.Which diagnostics"

    .line 295
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 296
    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReportWhich(Ljava/io/PrintStream;)V

    const-string v0, "XML Parser information"

    .line 298
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 299
    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReportParserInfo(Ljava/io/PrintStream;)V

    const-string v0, "System properties"

    .line 301
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 302
    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReportSystemProperties(Ljava/io/PrintStream;)V

    const-string v0, "Temp dir"

    .line 304
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 305
    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReportTempDir(Ljava/io/PrintStream;)V

    const-string v0, "Locale information"

    .line 307
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 308
    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReportLocale(Ljava/io/PrintStream;)V

    const-string v0, "Proxy information"

    .line 310
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->header(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 311
    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReportProxy(Ljava/io/PrintStream;)V

    .line 313
    invoke-virtual {p0}, Ljava/io/PrintStream;->println()V

    return-void
.end method

.method private static doReportAntHomeLibraries(Ljava/io/PrintStream;)V
    .locals 2

    .line 381
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "ant.home: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "ant.home"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 382
    invoke-static {}, Lorg/apache/tools/ant/Diagnostics;->listLibraries()[Ljava/io/File;

    move-result-object v0

    .line 383
    invoke-static {v0, p0}, Lorg/apache/tools/ant/Diagnostics;->printLibraries([Ljava/io/File;Ljava/io/PrintStream;)V

    return-void
.end method

.method private static doReportAntProperties(Ljava/io/PrintStream;)V
    .locals 3

    .line 367
    new-instance v0, Lorg/apache/tools/ant/Project;

    invoke-direct {v0}, Lorg/apache/tools/ant/Project;-><init>()V

    .line 368
    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->initProperties()V

    .line 369
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "ant.version: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "ant.version"

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 370
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "ant.java.version: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "ant.java.version"

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 372
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "ant.core.lib: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "ant.core.lib"

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 373
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "ant.home: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "ant.home"

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static doReportLocale(Ljava/io/PrintStream;)V
    .locals 10

    .line 574
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 575
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    .line 576
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Timezone "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/util/TimeZone;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " offset="

    invoke-virtual {v8, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 v5, 0x5

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/4 v6, 0x7

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/16 v7, 0xb

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    mul-int/lit8 v7, v7, 0x3c

    const/16 v9, 0xc

    invoke-virtual {v0, v9}, Ljava/util/Calendar;->get(I)I

    move-result v9

    add-int/2addr v7, v9

    mul-int/lit8 v7, v7, 0x3c

    const/16 v9, 0xd

    invoke-virtual {v0, v9}, Ljava/util/Calendar;->get(I)I

    move-result v9

    add-int/2addr v7, v9

    mul-int/lit16 v7, v7, 0x3e8

    const/16 v9, 0xe

    invoke-virtual {v0, v9}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/2addr v7, v0

    invoke-virtual/range {v1 .. v7}, Ljava/util/TimeZone;->getOffset(IIIIII)I

    move-result v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static doReportParserInfo(Ljava/io/PrintStream;)V
    .locals 3

    .line 492
    invoke-static {}, Lorg/apache/tools/ant/Diagnostics;->getXmlParserName()Ljava/lang/String;

    move-result-object v0

    .line 493
    invoke-static {}, Lorg/apache/tools/ant/Diagnostics;->getXMLParserLocation()Ljava/lang/String;

    move-result-object v1

    const-string v2, "XML Parser"

    .line 494
    invoke-static {p0, v2, v0, v1}, Lorg/apache/tools/ant/Diagnostics;->printParserInfo(Ljava/io/PrintStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    invoke-static {}, Lorg/apache/tools/ant/Diagnostics;->getNamespaceParserName()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lorg/apache/tools/ant/Diagnostics;->getNamespaceParserLocation()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Namespace-aware parser"

    invoke-static {p0, v2, v0, v1}, Lorg/apache/tools/ant/Diagnostics;->printParserInfo(Ljava/io/PrintStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static doReportProxy(Ljava/io/PrintStream;)V
    .locals 2

    const-string v0, "http.proxyHost"

    .line 612
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "http.proxyPort"

    .line 613
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "http.proxyUser"

    .line 614
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "http.proxyPassword"

    .line 615
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "http.nonProxyHosts"

    .line 616
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "https.proxyHost"

    .line 617
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "https.proxyPort"

    .line 618
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "https.nonProxyHosts"

    .line 619
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "ftp.proxyHost"

    .line 620
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "ftp.proxyPort"

    .line 621
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "ftp.nonProxyHosts"

    .line 622
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "socksProxyHost"

    .line 623
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "socksProxyPort"

    .line 624
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "java.net.socks.username"

    .line 625
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    const-string v0, "java.net.socks.password"

    .line 626
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    .line 628
    invoke-static {}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJavaVersionNumber()I

    move-result v0

    const/16 v1, 0xf

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const-string v0, "java.net.useSystemProxies"

    .line 631
    invoke-static {p0, v0}, Lorg/apache/tools/ant/Diagnostics;->printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V

    :try_start_0
    const-string v0, "org.apache.tools.ant.util.java15.ProxyDiagnostics"

    .line 635
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 636
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Java1.5+ proxy settings:"

    .line 637
    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 638
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static doReportSystemProperties(Ljava/io/PrintStream;)V
    .locals 4

    .line 331
    :try_start_0
    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 333
    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->ignoreThrowable(Ljava/lang/Throwable;)V

    const-string v0, "Access to System.getProperties() blocked by a security manager"

    .line 334
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 337
    :goto_0
    invoke-virtual {v0}, Ljava/util/Properties;->propertyNames()Ljava/util/Enumeration;

    move-result-object v0

    .line 338
    :goto_1
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 339
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 340
    invoke-static {v1}, Lorg/apache/tools/ant/Diagnostics;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 341
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " : "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    return-void
.end method

.method private static doReportTasksAvailability(Ljava/io/PrintStream;)V
    .locals 6

    .line 451
    sget-object v0, Lorg/apache/tools/ant/Diagnostics;->class$org$apache$tools$ant$Main:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.apache.tools.ant.Main"

    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/Diagnostics;->class$org$apache$tools$ant$Main:Ljava/lang/Class;

    :cond_0
    const-string v1, "/org/apache/tools/ant/taskdefs/defaults.properties"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "None available"

    .line 454
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 456
    :cond_1
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    .line 458
    :try_start_0
    invoke-virtual {v1, v0}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 459
    invoke-virtual {v1}, Ljava/util/Properties;->keys()Ljava/util/Enumeration;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 460
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 461
    invoke-virtual {v1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    .line 463
    :try_start_1
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 464
    invoke-virtual {v1, v2}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_0

    .line 472
    :catch_0
    :try_start_2
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " : Initialization error"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    move-exception v3

    .line 469
    invoke-virtual {v3}, Ljava/lang/NoClassDefFoundError;->getMessage()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x2f

    const/16 v5, 0x2e

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    .line 470
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " : Missing dependency "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 466
    :catch_2
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " : Not Available "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "(the implementation class is not present)"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 475
    :cond_2
    invoke-virtual {v1}, Ljava/util/Properties;->size()I

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "All defined tasks are available"

    .line 476
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string v0, "A task being missing/unavailable should only matter if you are trying to use it"

    .line 478
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_1

    :catch_3
    move-exception v0

    .line 482
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private static doReportTempDir(Ljava/io/PrintStream;)V
    .locals 9

    const-string v0, "java.io.tmpdir"

    .line 521
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "Warning: java.io.tmpdir is undefined"

    .line 523
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    .line 526
    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Temp dir is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 527
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 528
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 529
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Warning, java.io.tmpdir directory does not exist: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    .line 534
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x0

    :try_start_0
    const-string v5, "diag"

    const-string v6, "txt"

    .line 538
    invoke-static {v5, v6, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 540
    :try_start_1
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v6, 0x400

    :try_start_2
    new-array v6, v6, [B

    const/4 v7, 0x0

    :goto_0
    const/16 v8, 0x20

    if-ge v7, v8, :cond_2

    .line 543
    invoke-virtual {v5, v6}, Ljava/io/FileOutputStream;->write([B)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 545
    :cond_2
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 547
    :try_start_3
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    .line 548
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    const-string v7, "Temp dir is writeable"

    .line 549
    invoke-virtual {p0, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sub-long/2addr v5, v2

    .line 551
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Temp dir alignment with system clock is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v3, " ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 552
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/16 v5, 0x2710

    cmp-long v7, v2, v5

    if-lez v7, :cond_3

    const-string v2, "Warning: big clock drift -maybe a network filesystem"

    .line 553
    invoke-virtual {p0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 561
    :cond_3
    invoke-static {v4}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    if-eqz v1, :cond_4

    .line 562
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 563
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_4

    :catch_0
    move-exception v2

    goto :goto_1

    :catchall_1
    move-exception p0

    goto :goto_5

    :catch_1
    move-exception v2

    move-object v5, v4

    :goto_1
    move-object v4, v1

    goto :goto_2

    :catchall_2
    move-exception p0

    move-object v1, v4

    goto :goto_5

    :catch_2
    move-exception v2

    move-object v5, v4

    .line 556
    :goto_2
    :try_start_4
    invoke-static {v2}, Lorg/apache/tools/ant/Diagnostics;->ignoreThrowable(Ljava/lang/Throwable;)V

    .line 557
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Failed to create a temporary file in the temp dir "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 559
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "File  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, " could not be created/written to"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 561
    invoke-static {v5}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    if-eqz v4, :cond_4

    .line 562
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 563
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_4
    :goto_3
    return-void

    :catchall_3
    move-exception p0

    move-object v1, v4

    :goto_4
    move-object v4, v5

    .line 561
    :goto_5
    invoke-static {v4}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    if-eqz v1, :cond_5

    .line 562
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 563
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_5
    throw p0
.end method

.method private static doReportUserHomeLibraries(Ljava/io/PrintStream;)V
    .locals 3

    const-string v0, "user.home"

    .line 392
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 393
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "user.home: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 394
    new-instance v1, Ljava/io/File;

    sget-object v2, Lorg/apache/tools/ant/launch/Launcher;->USER_LIBDIR:Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    invoke-static {v1}, Lorg/apache/tools/ant/Diagnostics;->listJarFiles(Ljava/io/File;)[Ljava/io/File;

    move-result-object v0

    .line 396
    invoke-static {v0, p0}, Lorg/apache/tools/ant/Diagnostics;->printLibraries([Ljava/io/File;Ljava/io/PrintStream;)V

    return-void
.end method

.method private static doReportWhich(Ljava/io/PrintStream;)V
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "org.apache.env.Which"

    .line 423
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "main"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    .line 424
    sget-object v5, Lorg/apache/tools/ant/Diagnostics;->array$Ljava$lang$String:Ljava/lang/Class;

    if-nez v5, :cond_0

    const-string v5, "[Ljava.lang.String;"

    invoke-static {v5}, Lorg/apache/tools/ant/Diagnostics;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sput-object v5, Lorg/apache/tools/ant/Diagnostics;->array$Ljava$lang$String:Ljava/lang/Class;

    goto :goto_0

    :cond_0
    sget-object v5, Lorg/apache/tools/ant/Diagnostics;->array$Ljava$lang$String:Ljava/lang/Class;

    :goto_0
    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    new-array v3, v6, [Ljava/lang/String;

    aput-object v3, v2, v6

    .line 426
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 431
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object v0

    goto :goto_1

    :catch_1
    const-string v1, "Not available."

    .line 428
    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const-string v1, "Download it at http://xml.apache.org/commons/"

    .line 429
    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_1
    if-eqz v0, :cond_2

    const-string v1, "Error while running org.apache.env.Which"

    .line 437
    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 438
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    return-void
.end method

.method private static getClassLocation(Ljava/lang/Class;)Ljava/lang/String;
    .locals 0

    .line 257
    invoke-static {p0}, Lorg/apache/tools/ant/util/LoaderUtils;->getClassSource(Ljava/lang/Class;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 258
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static getImplementationVersion(Ljava/lang/Class;)Ljava/lang/String;
    .locals 0

    .line 168
    invoke-virtual {p0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object p0

    .line 169
    invoke-virtual {p0}, Ljava/lang/Package;->getImplementationVersion()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getNamespaceParserLocation()Ljava/lang/String;
    .locals 1

    .line 233
    :try_start_0
    invoke-static {}, Lorg/apache/tools/ant/util/JAXPUtils;->getNamespaceXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0

    .line 234
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->getClassLocation(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 237
    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->ignoreThrowable(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getNamespaceParserName()Ljava/lang/String;
    .locals 1

    .line 222
    :try_start_0
    invoke-static {}, Lorg/apache/tools/ant/util/JAXPUtils;->getNamespaceXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0

    .line 223
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 226
    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->ignoreThrowable(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 355
    :try_start_0
    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "Access to this property blocked by a security manager"

    :goto_0
    return-object p0
.end method

.method private static getSAXParser()Ljavax/xml/parsers/SAXParser;
    .locals 2

    .line 192
    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 198
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 201
    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->ignoreThrowable(Ljava/lang/Throwable;)V

    :goto_0
    return-object v1
.end method

.method private static getXMLParserLocation()Ljava/lang/String;
    .locals 1

    .line 212
    invoke-static {}, Lorg/apache/tools/ant/Diagnostics;->getSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 216
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->getClassLocation(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getXmlParserName()Ljava/lang/String;
    .locals 1

    .line 177
    invoke-static {}, Lorg/apache/tools/ant/Diagnostics;->getSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "Could not create an XML Parser"

    return-object v0

    .line 183
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static header(Ljava/io/PrintStream;Ljava/lang/String;)V
    .locals 2

    .line 317
    invoke-virtual {p0}, Ljava/io/PrintStream;->println()V

    const-string v0, "-------------------------------------------"

    .line 318
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const-string v1, " "

    .line 319
    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 320
    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 321
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static ignoreThrowable(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public static isOptionalAvailable()Z
    .locals 1

    :try_start_0
    const-string v0, "org.apache.tools.ant.taskdefs.optional.Test"

    .line 89
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method private static listJarFiles(Ljava/io/File;)[Ljava/io/File;
    .locals 1

    .line 142
    new-instance v0, Lorg/apache/tools/ant/Diagnostics$1;

    invoke-direct {v0}, Lorg/apache/tools/ant/Diagnostics$1;-><init>()V

    .line 148
    invoke-virtual {p0, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static listLibraries()[Ljava/io/File;
    .locals 3

    const-string v0, "ant.home"

    .line 127
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 131
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "lib"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    invoke-static {v1}, Lorg/apache/tools/ant/Diagnostics;->listJarFiles(Ljava/io/File;)[Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 0

    .line 157
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p0}, Lorg/apache/tools/ant/Diagnostics;->doReport(Ljava/io/PrintStream;)V

    return-void
.end method

.method private static printLibraries([Ljava/io/File;Ljava/io/PrintStream;)V
    .locals 4

    if-nez p0, :cond_0

    const-string p0, "No such directory."

    .line 406
    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 409
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 410
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    aget-object v2, p0, v0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    aget-object v2, p0, v0

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v2, " bytes)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static printParserInfo(Ljava/io/PrintStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "unknown"

    if-nez p2, :cond_0

    move-object p2, v0

    :cond_0
    if-nez p3, :cond_1

    move-object p3, v0

    .line 510
    :cond_1
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 511
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " Location: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static printProperty(Ljava/io/PrintStream;Ljava/lang/String;)V
    .locals 1

    .line 595
    invoke-static {p1}, Lorg/apache/tools/ant/Diagnostics;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 597
    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const-string p1, " = "

    .line 598
    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/16 p1, 0x22

    .line 599
    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->print(C)V

    .line 600
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 601
    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(C)V

    :cond_0
    return-void
.end method

.method public static validateVersion()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    :try_start_0
    const-string v0, "org.apache.tools.ant.taskdefs.optional.Test"

    .line 103
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 105
    sget-object v1, Lorg/apache/tools/ant/Diagnostics;->class$org$apache$tools$ant$Main:Ljava/lang/Class;

    if-nez v1, :cond_0

    const-string v1, "org.apache.tools.ant.Main"

    invoke-static {v1}, Lorg/apache/tools/ant/Diagnostics;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/Diagnostics;->class$org$apache$tools$ant$Main:Ljava/lang/Class;

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/apache/tools/ant/Diagnostics;->class$org$apache$tools$ant$Main:Ljava/lang/Class;

    :goto_0
    invoke-static {v1}, Lorg/apache/tools/ant/Diagnostics;->getImplementationVersion(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v1

    .line 106
    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->getImplementationVersion(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_2

    .line 108
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 109
    :cond_1
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Invalid implementation version between Ant core and Ant optional tasks.\n core    : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " optional: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 116
    invoke-static {v0}, Lorg/apache/tools/ant/Diagnostics;->ignoreThrowable(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    return-void
.end method
