.class public Lorg/apache/tools/ant/taskdefs/Manifest;
.super Ljava/lang/Object;
.source "Manifest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Manifest$Section;,
        Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;
    }
.end annotation


# static fields
.field public static final ATTRIBUTE_CLASSPATH:Ljava/lang/String; = "Class-Path"

.field public static final ATTRIBUTE_FROM:Ljava/lang/String; = "From"

.field public static final ATTRIBUTE_MANIFEST_VERSION:Ljava/lang/String; = "Manifest-Version"

.field public static final ATTRIBUTE_NAME:Ljava/lang/String; = "Name"

.field public static final ATTRIBUTE_SIGNATURE_VERSION:Ljava/lang/String; = "Signature-Version"

.field public static final DEFAULT_MANIFEST_VERSION:Ljava/lang/String; = "1.0"

.field public static final EOL:Ljava/lang/String; = "\r\n"

.field public static final ERROR_FROM_FORBIDDEN:Ljava/lang/String; = "Manifest attributes should not start with \"From\" in \""

.field public static final JAR_ENCODING:Ljava/lang/String; = "UTF-8"

.field public static final MAX_LINE_LENGTH:I = 0x48

.field public static final MAX_SECTION_LENGTH:I = 0x46

.field static synthetic class$org$apache$tools$ant$taskdefs$Manifest:Ljava/lang/Class;


# instance fields
.field private mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

.field private manifestVersion:Ljava/lang/String;

.field private sectionIndex:Ljava/util/Vector;

.field private sections:Ljava/util/Hashtable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 768
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "1.0"

    .line 717
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    .line 720
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    .line 723
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sections:Ljava/util/Hashtable;

    .line 726
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sectionIndex:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 769
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/taskdefs/ManifestException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 781
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "1.0"

    .line 717
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    .line 720
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    .line 723
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sections:Ljava/util/Hashtable;

    .line 726
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sectionIndex:Ljava/util/Vector;

    .line 782
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 784
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->read(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object p1

    .line 785
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    const-string v2, "Manifest-Version"

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 788
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    .line 789
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->removeAttribute(Ljava/lang/String;)V

    .line 793
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 794
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 798
    :cond_1
    new-instance v2, Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-direct {v2}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;-><init>()V

    if-nez p1, :cond_3

    .line 800
    new-instance p1, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;

    invoke-direct {p1, v1}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;-><init>(Ljava/lang/String;)V

    .line 801
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "Name"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 807
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 802
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/taskdefs/ManifestException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Manifest sections should start with a \"Name\" attribute and not \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "\""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/taskdefs/ManifestException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 812
    :cond_3
    new-instance v3, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;

    invoke-direct {v3, v1}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;-><init>(Ljava/lang/String;)V

    .line 813
    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->addAttributeAndCheck(Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;)Ljava/lang/String;

    .line 816
    :goto_1
    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->setName(Ljava/lang/String;)V

    .line 817
    invoke-virtual {v2, v0}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->read(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object p1

    .line 818
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/Manifest;->addConfiguredSection(Lorg/apache/tools/ant/taskdefs/Manifest$Section;)V

    goto :goto_0

    :cond_4
    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 740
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

.method public static getDefaultManifest()Lorg/apache/tools/ant/taskdefs/Manifest;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "/org/apache/tools/ant/defaultManifest.mf"

    .line 740
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Manifest;->class$org$apache$tools$ant$taskdefs$Manifest:Ljava/lang/Class;

    if-nez v2, :cond_0

    const-string v2, "org.apache.tools.ant.taskdefs.Manifest"

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Manifest;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/apache/tools/ant/taskdefs/Manifest;->class$org$apache$tools$ant$taskdefs$Manifest:Ljava/lang/Class;

    goto :goto_0

    :cond_0
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Manifest;->class$org$apache$tools$ant$taskdefs$Manifest:Ljava/lang/Class;

    :goto_0
    invoke-virtual {v2, v1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catch Lorg/apache/tools/ant/taskdefs/ManifestException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_1

    .line 746
    :try_start_1
    new-instance v1, Ljava/io/InputStreamReader;

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Lorg/apache/tools/ant/taskdefs/ManifestException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 747
    :try_start_2
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Manifest;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/Manifest;-><init>(Ljava/io/Reader;)V

    .line 748
    new-instance v3, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;

    const-string v4, "Created-By"

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "java.vm.version"

    invoke-static {v6}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v6, " ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v6, "java.vm.vendor"

    invoke-static {v6}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 751
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Manifest;->getMainSection()Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    move-result-object v4

    invoke-static {v4, v3}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->access$000(Lorg/apache/tools/ant/taskdefs/Manifest$Section;Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;)V
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lorg/apache/tools/ant/taskdefs/ManifestException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 762
    :goto_1
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V

    .line 763
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    return-object v0

    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_4

    :catch_2
    move-object v0, v1

    goto :goto_2

    :catchall_0
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    goto :goto_5

    :catch_3
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    goto :goto_3

    :catch_4
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    goto :goto_4

    .line 754
    :catch_5
    :goto_2
    :try_start_3
    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    :try_end_3
    .catch Lorg/apache/tools/ant/taskdefs/ManifestException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 755
    :try_start_4
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Manifest;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/Manifest;-><init>(Ljava/io/Reader;)V
    :try_end_4
    .catch Lorg/apache/tools/ant/taskdefs/ManifestException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    .line 742
    :cond_1
    :try_start_5
    new-instance v3, Lorg/apache/tools/ant/BuildException;

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "Could not find default manifest: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_5
    .catch Lorg/apache/tools/ant/taskdefs/ManifestException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :catchall_1
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    move-object v1, v2

    goto :goto_5

    :catch_6
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    move-object v1, v2

    .line 760
    :goto_3
    :try_start_6
    new-instance v3, Lorg/apache/tools/ant/BuildException;

    const-string v4, "Unable to read default manifest"

    invoke-direct {v3, v4, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :catch_7
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    move-object v1, v2

    .line 758
    :goto_4
    new-instance v3, Lorg/apache/tools/ant/BuildException;

    const-string v4, "Default manifest is invalid !!"

    invoke-direct {v3, v4, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    .line 762
    :goto_5
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V

    .line 763
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    throw v0
.end method


# virtual methods
.method public addConfiguredAttribute(Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/taskdefs/ManifestException;
        }
    .end annotation

    .line 850
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;->getKey()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;->getValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 853
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;->getKey()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Manifest-Version"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 854
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    goto :goto_0

    .line 856
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->addConfiguredAttribute(Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;)V

    :goto_0
    return-void

    .line 851
    :cond_1
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Attributes must have name and value"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addConfiguredSection(Lorg/apache/tools/ant/taskdefs/Manifest$Section;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/taskdefs/ManifestException;
        }
    .end annotation

    .line 831
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 835
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sections:Ljava/util/Hashtable;

    invoke-virtual {v1, v0, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 836
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sectionIndex:Ljava/util/Vector;

    invoke-virtual {p1, v0}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 837
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sectionIndex:Ljava/util/Vector;

    invoke-virtual {p1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    return-void

    .line 833
    :cond_1
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Sections must have a name"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 1013
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 1021
    :cond_1
    check-cast p1, Lorg/apache/tools/ant/taskdefs/Manifest;

    .line 1022
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    if-nez v1, :cond_2

    .line 1023
    iget-object v1, p1, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    if-eqz v1, :cond_3

    return v0

    .line 1026
    :cond_2
    iget-object v2, p1, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 1030
    :cond_3
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    iget-object v2, p1, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v0

    .line 1034
    :cond_4
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sections:Ljava/util/Hashtable;

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/Manifest;->sections:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_5
    :goto_0
    return v0
.end method

.method public getMainSection()Lorg/apache/tools/ant/taskdefs/Manifest$Section;
    .locals 1

    .line 1052
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    return-object v0
.end method

.method public getManifestVersion()Ljava/lang/String;
    .locals 1

    .line 1043
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getSection(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/Manifest$Section;
    .locals 1

    .line 1063
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sections:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    return-object p1
.end method

.method public getSectionNames()Ljava/util/Enumeration;
    .locals 1

    .line 1072
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sectionIndex:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method public getWarnings()Ljava/util/Enumeration;
    .locals 4

    .line 971
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 973
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->getWarnings()Ljava/util/Enumeration;

    move-result-object v1

    .line 974
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 975
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 979
    :cond_0
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sections:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .line 980
    :cond_1
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 981
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    .line 982
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->getWarnings()Ljava/util/Enumeration;

    move-result-object v2

    .line 983
    :goto_1
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 984
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    .line 988
    :cond_2
    invoke-virtual {v0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 998
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 999
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    .line 1001
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    .line 1002
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sections:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    return v1
.end method

.method public merge(Lorg/apache/tools/ant/taskdefs/Manifest;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/taskdefs/ManifestException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 869
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Manifest;->merge(Lorg/apache/tools/ant/taskdefs/Manifest;Z)V

    return-void
.end method

.method public merge(Lorg/apache/tools/ant/taskdefs/Manifest;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/taskdefs/ManifestException;
        }
    .end annotation

    if-eqz p1, :cond_4

    if-eqz p2, :cond_0

    .line 886
    iget-object p2, p1, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {p2}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    goto :goto_0

    .line 888
    :cond_0
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    iget-object v0, p1, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {p2, v0}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->merge(Lorg/apache/tools/ant/taskdefs/Manifest$Section;)V

    .line 891
    :goto_0
    iget-object p2, p1, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    if-eqz p2, :cond_1

    .line 892
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    .line 895
    :cond_1
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Manifest;->getSectionNames()Ljava/util/Enumeration;

    move-result-object p2

    .line 896
    :cond_2
    :goto_1
    invoke-interface {p2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 897
    invoke-interface {p2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 898
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sections:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    .line 899
    iget-object v2, p1, Lorg/apache/tools/ant/taskdefs/Manifest;->sections:Ljava/util/Hashtable;

    invoke-virtual {v2, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    if-nez v1, :cond_3

    if-eqz v0, :cond_2

    .line 903
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Manifest;->addConfiguredSection(Lorg/apache/tools/ant/taskdefs/Manifest$Section;)V

    goto :goto_1

    .line 906
    :cond_3
    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->merge(Lorg/apache/tools/ant/taskdefs/Manifest$Section;)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 956
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 958
    :try_start_0
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/Manifest;->write(Ljava/io/PrintWriter;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 962
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public write(Ljava/io/PrintWriter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 920
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Manifest-Version: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->manifestVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 921
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    const-string v2, "Signature-Version"

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 924
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Signature-Version: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 926
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->removeAttribute(Ljava/lang/String;)V

    .line 928
    :cond_0
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->write(Ljava/io/PrintWriter;)V

    if-eqz v0, :cond_1

    .line 933
    :try_start_0
    new-instance v1, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 935
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->mainSection:Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->addConfiguredAttribute(Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;)V
    :try_end_0
    .catch Lorg/apache/tools/ant/taskdefs/ManifestException; {:try_start_0 .. :try_end_0} :catch_0

    .line 941
    :catch_0
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Manifest;->sectionIndex:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 942
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 943
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 944
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/Manifest;->getSection(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    move-result-object v1

    .line 945
    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->write(Ljava/io/PrintWriter;)V

    goto :goto_0

    :cond_2
    return-void
.end method
