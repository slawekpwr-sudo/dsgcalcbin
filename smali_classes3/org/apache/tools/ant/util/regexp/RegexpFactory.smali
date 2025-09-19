.class public Lorg/apache/tools/ant/util/regexp/RegexpFactory;
.super Lorg/apache/tools/ant/util/regexp/RegexpMatcherFactory;
.source "RegexpFactory.java"


# static fields
.field static synthetic class$org$apache$tools$ant$util$regexp$Regexp:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$util$regexp$RegexpFactory:Ljava/lang/Class;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lorg/apache/tools/ant/util/regexp/RegexpMatcherFactory;-><init>()V

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 107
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


# virtual methods
.method protected createRegexpInstance(Ljava/lang/String;)Lorg/apache/tools/ant/util/regexp/Regexp;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 107
    sget-object v0, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->class$org$apache$tools$ant$util$regexp$RegexpFactory:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.apache.tools.ant.util.regexp.RegexpFactory"

    invoke-static {v0}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->class$org$apache$tools$ant$util$regexp$RegexpFactory:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sget-object v1, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->class$org$apache$tools$ant$util$regexp$Regexp:Ljava/lang/Class;

    if-nez v1, :cond_1

    const-string v1, "org.apache.tools.ant.util.regexp.Regexp"

    invoke-static {v1}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->class$org$apache$tools$ant$util$regexp$Regexp:Ljava/lang/Class;

    :cond_1
    invoke-static {p1, v0, v1}, Lorg/apache/tools/ant/util/ClasspathUtils;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/util/regexp/Regexp;

    return-object p1
.end method

.method public newRegexp()Lorg/apache/tools/ant/util/regexp/Regexp;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 44
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->newRegexp(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/util/regexp/Regexp;

    move-result-object v0

    return-object v0
.end method

.method public newRegexp(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/util/regexp/Regexp;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "ant.regexp.regexpimpl"

    if-nez p1, :cond_0

    .line 57
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 59
    :cond_0
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 63
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->createRegexpInstance(Ljava/lang/String;)Lorg/apache/tools/ant/util/regexp/Regexp;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    :try_start_0
    const-string v0, "java.util.regex.Matcher"

    .line 71
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->testAvailability(Ljava/lang/String;)V

    const-string v0, "org.apache.tools.ant.util.regexp.Jdk14RegexpRegexp"

    .line 72
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->createRegexpInstance(Ljava/lang/String;)Lorg/apache/tools/ant/util/regexp/Regexp;

    move-result-object p1
    :try_end_0
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    .line 74
    invoke-static {}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJavaVersionNumber()I

    move-result v1

    const/16 v2, 0xe

    const/4 v3, 0x1

    if-ge v1, v2, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-static {p1, v0, v1}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->orCause(Ljava/lang/Throwable;Lorg/apache/tools/ant/BuildException;Z)Ljava/lang/Throwable;

    move-result-object p1

    :try_start_1
    const-string v0, "org.apache.oro.text.regex.Pattern"

    .line 80
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->testAvailability(Ljava/lang/String;)V

    const-string v0, "org.apache.tools.ant.util.regexp.JakartaOroRegexp"

    .line 81
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->createRegexpInstance(Ljava/lang/String;)Lorg/apache/tools/ant/util/regexp/Regexp;

    move-result-object p1
    :try_end_1
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    move-exception v0

    .line 83
    invoke-static {p1, v0, v3}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->orCause(Ljava/lang/Throwable;Lorg/apache/tools/ant/BuildException;Z)Ljava/lang/Throwable;

    move-result-object p1

    :try_start_2
    const-string v0, "org.apache.regexp.RE"

    .line 87
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->testAvailability(Ljava/lang/String;)V

    const-string v0, "org.apache.tools.ant.util.regexp.JakartaRegexpRegexp"

    .line 88
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->createRegexpInstance(Ljava/lang/String;)Lorg/apache/tools/ant/util/regexp/Regexp;

    move-result-object p1
    :try_end_2
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_2 .. :try_end_2} :catch_2

    return-object p1

    :catch_2
    move-exception v0

    .line 90
    invoke-static {p1, v0, v3}, Lorg/apache/tools/ant/util/regexp/RegexpFactory;->orCause(Ljava/lang/Throwable;Lorg/apache/tools/ant/BuildException;Z)Ljava/lang/Throwable;

    move-result-object p1

    .line 92
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "No supported regular expression matcher found"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz p1, :cond_3

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_3
    const-string v2, ""

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
