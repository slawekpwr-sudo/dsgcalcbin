.class public final Lorg/apache/tools/ant/util/JavaEnvUtils;
.super Ljava/lang/Object;
.source "JavaEnvUtils.java"


# static fields
.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field private static final IS_AIX:Z

.field private static final IS_DOS:Z

.field private static final IS_NETWARE:Z

.field public static final JAVA_1_0:Ljava/lang/String; = "1.0"

.field public static final JAVA_1_1:Ljava/lang/String; = "1.1"

.field public static final JAVA_1_2:Ljava/lang/String; = "1.2"

.field public static final JAVA_1_3:Ljava/lang/String; = "1.3"

.field public static final JAVA_1_4:Ljava/lang/String; = "1.4"

.field public static final JAVA_1_5:Ljava/lang/String; = "1.5"

.field public static final JAVA_1_6:Ljava/lang/String; = "1.6"

.field private static final JAVA_HOME:Ljava/lang/String;

.field public static final VERSION_1_0:I = 0xa

.field public static final VERSION_1_1:I = 0xb

.field public static final VERSION_1_2:I = 0xc

.field public static final VERSION_1_3:I = 0xd

.field public static final VERSION_1_4:I = 0xe

.field public static final VERSION_1_5:I = 0xf

.field public static final VERSION_1_6:I = 0x10

.field private static javaVersion:Ljava/lang/String;

.field private static javaVersionNumber:I

.field private static jrePackages:Ljava/util/Vector;

.field private static kaffeDetected:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "dos"

    .line 40
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->IS_DOS:Z

    const-string v0, "netware"

    .line 42
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->IS_NETWARE:Z

    const-string v0, "aix"

    .line 44
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->IS_AIX:Z

    const-string v0, "java.home"

    .line 47
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->JAVA_HOME:Ljava/lang/String;

    .line 50
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    const/4 v0, 0x1

    :try_start_0
    const-string v1, "1.0"

    .line 111
    sput-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersion:Ljava/lang/String;

    const/16 v1, 0xa

    .line 112
    sput v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    const-string v1, "java.lang.Void"

    .line 113
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v1, "1.1"

    .line 114
    sput-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersion:Ljava/lang/String;

    .line 115
    sget v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    add-int/2addr v1, v0

    sput v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    const-string v1, "java.lang.ThreadLocal"

    .line 116
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v1, "1.2"

    .line 117
    sput-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersion:Ljava/lang/String;

    .line 118
    sget v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    add-int/2addr v1, v0

    sput v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    const-string v1, "java.lang.StrictMath"

    .line 119
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v1, "1.3"

    .line 120
    sput-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersion:Ljava/lang/String;

    .line 121
    sget v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    add-int/2addr v1, v0

    sput v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    const-string v1, "java.lang.CharSequence"

    .line 122
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v1, "1.4"

    .line 123
    sput-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersion:Ljava/lang/String;

    .line 124
    sget v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    add-int/2addr v1, v0

    sput v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    const-string v1, "java.net.Proxy"

    .line 125
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v1, "1.5"

    .line 126
    sput-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersion:Ljava/lang/String;

    .line 127
    sget v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    add-int/2addr v1, v0

    sput v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    const-string v1, "java.util.ServiceLoader"

    .line 128
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v1, "1.6"

    .line 129
    sput-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersion:Ljava/lang/String;

    .line 130
    sget v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    add-int/2addr v1, v0

    sput v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v1, 0x0

    .line 135
    sput-boolean v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->kaffeDetected:Z

    :try_start_1
    const-string v1, "kaffe.util.NotImplemented"

    .line 137
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 138
    sput-boolean v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->kaffeDetected:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 300
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    sget-boolean p0, Lorg/apache/tools/ant/util/JavaEnvUtils;->IS_DOS:Z

    if-eqz p0, :cond_0

    const-string p0, ".exe"

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildJrePackages()V
    .locals 2

    .line 326
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    .line 327
    sget v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 331
    :pswitch_0
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "com.sun.org.apache"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 334
    :pswitch_1
    sget v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_0

    .line 335
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "org.apache.crimson"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 336
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "org.apache.xalan"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 337
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "org.apache.xml"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 338
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "org.apache.xpath"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 340
    :cond_0
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "org.ietf.jgss"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 341
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "org.w3c.dom"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 342
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "org.xml.sax"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 345
    :pswitch_2
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "org.omg"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 346
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "com.sun.corba"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 347
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "com.sun.jndi"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 348
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "com.sun.media"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 349
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "com.sun.naming"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 350
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "com.sun.org.omg"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 351
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "com.sun.rmi"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 352
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "sunw.io"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 353
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "sunw.util"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 356
    :pswitch_3
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "com.sun.java"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 357
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "com.sun.image"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 363
    :goto_0
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "sun"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 364
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "java"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 365
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    const-string v1, "javax"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static createVmsJavaOptionFile([Ljava/lang/String;)Ljava/io/File;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 443
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    const-string v1, "ANT"

    const-string v2, ".JAVA_OPTS"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Lorg/apache/tools/ant/util/FileUtils;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;ZZ)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 446
    :try_start_0
    new-instance v2, Ljava/io/PrintWriter;

    new-instance v3, Ljava/io/BufferedWriter;

    new-instance v4, Ljava/io/FileWriter;

    invoke-direct {v4, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    invoke-direct {v2, v3}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    .line 447
    :goto_0
    :try_start_1
    array-length v3, p0

    if-ge v1, v3, :cond_0

    .line 448
    aget-object v3, p0, v1

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 453
    :cond_0
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Writer;)V

    return-object v0

    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_1

    :catchall_1
    move-exception p0

    :goto_1
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Writer;)V

    .line 451
    throw p0
.end method

.method private static findInDir(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 309
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/util/FileUtils;->normalize(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 311
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 312
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lorg/apache/tools/ant/util/JavaEnvUtils;->addExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 313
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v0

    :cond_1
    :goto_0
    return-object v1
.end method

.method public static getJavaHome()Ljava/lang/String;
    .locals 1

    .line 461
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->JAVA_HOME:Ljava/lang/String;

    return-object v0
.end method

.method public static getJavaVersion()Ljava/lang/String;
    .locals 1

    .line 149
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersion:Ljava/lang/String;

    return-object v0
.end method

.method public static getJavaVersionNumber()I
    .locals 1

    .line 160
    sget v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    return v0
.end method

.method public static getJdkExecutable(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 262
    sget-boolean v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->IS_NETWARE:Z

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 272
    sget-boolean v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->IS_AIX:Z

    if-eqz v1, :cond_1

    .line 275
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->JAVA_HOME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "/../sh"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->findInDir(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :cond_1
    if-nez v0, :cond_2

    .line 279
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->JAVA_HOME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "/../bin"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->findInDir(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :cond_2
    if-eqz v0, :cond_3

    .line 283
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 288
    :cond_3
    invoke-static {p0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJreExecutable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getJreExecutable(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 221
    sget-boolean v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->IS_NETWARE:Z

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 231
    sget-boolean v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->IS_AIX:Z

    if-eqz v1, :cond_1

    .line 234
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->JAVA_HOME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "/sh"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->findInDir(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :cond_1
    if-nez v0, :cond_2

    .line 238
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->JAVA_HOME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "/bin"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->findInDir(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :cond_2
    if-eqz v0, :cond_3

    .line 242
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 247
    :cond_3
    invoke-static {p0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->addExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getJrePackageTestCases()Ljava/util/Vector;
    .locals 4

    .line 375
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    const-string v1, "java.lang.Object"

    .line 376
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 377
    sget v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    const-string v2, "sun.audio.AudioPlayer"

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v1, "com.sun.org.apache.xerces.internal.jaxp.datatype.DatatypeFactoryImpl "

    .line 380
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 384
    :pswitch_1
    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 385
    sget v1, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersionNumber:I

    const/16 v3, 0xe

    if-ne v1, v3, :cond_0

    const-string v1, "org.apache.crimson.parser.ContentModel"

    .line 386
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "org.apache.xalan.processor.ProcessorImport"

    .line 387
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "org.apache.xml.utils.URI"

    .line 388
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "org.apache.xpath.XPathFactory"

    .line 389
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    const-string v1, "org.ietf.jgss.Oid"

    .line 391
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "org.w3c.dom.Attr"

    .line 392
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "org.xml.sax.XMLReader"

    .line 393
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :pswitch_2
    const-string v1, "org.omg.CORBA.Any"

    .line 396
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "com.sun.corba.se.internal.corba.AnyImpl"

    .line 397
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "com.sun.jndi.ldap.LdapURL"

    .line 398
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "com.sun.media.sound.Printer"

    .line 399
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "com.sun.naming.internal.VersionHelper"

    .line 400
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "com.sun.org.omg.CORBA.Initializer"

    .line 401
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "sunw.io.Serializable"

    .line 402
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "sunw.util.EventListener"

    .line 403
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :pswitch_3
    const-string v1, "javax.accessibility.Accessible"

    .line 406
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "sun.misc.BASE64Encoder"

    .line 407
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "com.sun.image.codec.jpeg.JPEGCodec"

    .line 408
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :goto_0
    const-string v1, "sun.reflect.SerializationConstructorAccessorImpl"

    .line 413
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v1, "sun.net.www.http.HttpClient"

    .line 414
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 415
    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static getJrePackages()Ljava/util/Vector;
    .locals 1

    .line 426
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    if-nez v0, :cond_0

    .line 427
    invoke-static {}, Lorg/apache/tools/ant/util/JavaEnvUtils;->buildJrePackages()V

    .line 429
    :cond_0
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->jrePackages:Ljava/util/Vector;

    return-object v0
.end method

.method public static isAtLeastJavaVersion(Ljava/lang/String;)Z
    .locals 1

    .line 189
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersion:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isJavaVersion(Ljava/lang/String;)Z
    .locals 1

    .line 174
    sget-object v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->javaVersion:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isKaffe()Z
    .locals 1

    .line 199
    sget-boolean v0, Lorg/apache/tools/ant/util/JavaEnvUtils;->kaffeDetected:Z

    return v0
.end method
