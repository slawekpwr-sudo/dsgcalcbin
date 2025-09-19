.class public abstract Lorg/apache/tools/ant/taskdefs/Definer;
.super Lorg/apache/tools/ant/taskdefs/DefBase;
.source "Definer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Definer$Format;,
        Lorg/apache/tools/ant/taskdefs/Definer$OnError;,
        Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;
    }
.end annotation


# static fields
.field private static final ANTLIB_XML:Ljava/lang/String; = "/antlib.xml"

.field private static resourceStack:Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;


# instance fields
.field private adaptTo:Ljava/lang/String;

.field private adaptToClass:Ljava/lang/Class;

.field private adapter:Ljava/lang/String;

.field private adapterClass:Ljava/lang/Class;

.field private classname:Ljava/lang/String;

.field private definerSet:Z

.field private file:Ljava/io/File;

.field private format:I

.field private name:Ljava/lang/String;

.field private onError:I

.field private resource:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 64
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;-><init>(Lorg/apache/tools/ant/taskdefs/Definer$1;)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Definer;->resourceStack:Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/DefBase;-><init>()V

    const/4 v0, 0x0

    .line 70
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->format:I

    .line 71
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->definerSet:Z

    .line 72
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->onError:I

    return-void
.end method

.method private fileToURL()Ljava/net/URL;
    .locals 5

    .line 326
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "File "

    if-nez v0, :cond_0

    .line 327
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Definer;->file:Ljava/io/File;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v3, " does not exist"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_1

    .line 329
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Definer;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_1

    .line 330
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Definer;->file:Ljava/io/File;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v3, " is not a file"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-nez v0, :cond_2

    .line 334
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toURL()Ljava/net/URL;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 337
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->file:Ljava/io/File;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v2, " cannot use as URL: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 342
    :cond_2
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->onError:I

    const/4 v3, 0x1

    if-eqz v2, :cond_5

    if-eq v2, v3, :cond_5

    const/4 v3, 0x2

    const/4 v4, 0x3

    if-eq v2, v3, :cond_4

    if-eq v2, v4, :cond_3

    goto :goto_1

    .line 344
    :cond_3
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 352
    :cond_4
    invoke-virtual {p0, v0, v4}, Lorg/apache/tools/ant/taskdefs/Definer;->log(Ljava/lang/String;I)V

    goto :goto_1

    .line 348
    :cond_5
    invoke-virtual {p0, v0, v3}, Lorg/apache/tools/ant/taskdefs/Definer;->log(Ljava/lang/String;I)V

    :goto_1
    return-object v1
.end method

.method private loadAntlib(Ljava/lang/ClassLoader;Ljava/net/URL;)V
    .locals 2

    .line 429
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getURI()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p2, v1}, Lorg/apache/tools/ant/taskdefs/Antlib;->createAntlib(Lorg/apache/tools/ant/Project;Ljava/net/URL;Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/Antlib;

    move-result-object p2

    .line 430
    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/taskdefs/Antlib;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 431
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getURI()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/taskdefs/Antlib;->setURI(Ljava/lang/String;)V

    .line 432
    invoke-virtual {p2}, Lorg/apache/tools/ant/taskdefs/Antlib;->execute()V
    :try_end_0
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 434
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p2

    invoke-static {p1, p2}, Lorg/apache/tools/ant/ProjectHelper;->addLocationToBuildException(Lorg/apache/tools/ant/BuildException;Lorg/apache/tools/ant/Location;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public static makeResourceFromURI(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x7

    .line 299
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "//"

    .line 301
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "/antlib.xml"

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 304
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".xml"

    .line 305
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 307
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 311
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v2, 0x2e

    const/16 v3, 0x2f

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    :goto_0
    return-object p0
.end method

.method private resourceToURLs(Ljava/lang/ClassLoader;)Ljava/util/Enumeration;
    .locals 4

    .line 364
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->resource:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/ClassLoader;->getResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 370
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-nez v0, :cond_3

    .line 371
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Could not load definitions from resource "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->resource:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, ". It could not be found."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 373
    iget v1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->onError:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    const/4 v3, 0x3

    if-eq v1, v2, :cond_1

    if-eq v1, v3, :cond_0

    goto :goto_0

    .line 375
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 381
    :cond_1
    invoke-virtual {p0, v0, v3}, Lorg/apache/tools/ant/taskdefs/Definer;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 378
    :cond_2
    invoke-virtual {p0, v0, v2}, Lorg/apache/tools/ant/taskdefs/Definer;->log(Ljava/lang/String;I)V

    :cond_3
    :goto_0
    return-object p1

    :catch_0
    move-exception p1

    .line 366
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Could not fetch resources named "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->resource:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, p1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method private tooManyDefinitions()V
    .locals 3

    .line 636
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Only one of the attributes name, file and resource can be set"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method


# virtual methods
.method protected addDefinition(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 580
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getURI()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p2}, Lorg/apache/tools/ant/ProjectHelper;->genComponentName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 582
    iget v1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->onError:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    .line 583
    invoke-static {p3, v0, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 586
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adapter:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 587
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adapter:Ljava/lang/String;

    invoke-static {v2, v0, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adapterClass:Ljava/lang/Class;

    .line 590
    :cond_1
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adaptTo:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 591
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adaptTo:Ljava/lang/String;

    invoke-static {v2, v0, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adaptToClass:Ljava/lang/Class;

    .line 594
    :cond_2
    new-instance v2, Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-direct {v2}, Lorg/apache/tools/ant/AntTypeDefinition;-><init>()V

    .line 595
    invoke-virtual {v2, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->setName(Ljava/lang/String;)V

    .line 596
    invoke-virtual {v2, p3}, Lorg/apache/tools/ant/AntTypeDefinition;->setClassName(Ljava/lang/String;)V

    .line 597
    invoke-virtual {v2, v1}, Lorg/apache/tools/ant/AntTypeDefinition;->setClass(Ljava/lang/Class;)V

    .line 598
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adapterClass:Ljava/lang/Class;

    invoke-virtual {v2, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->setAdapterClass(Ljava/lang/Class;)V

    .line 599
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adaptToClass:Ljava/lang/Class;

    invoke-virtual {v2, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->setAdaptToClass(Ljava/lang/Class;)V

    .line 600
    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->setClassLoader(Ljava/lang/ClassLoader;)V

    if-eqz v1, :cond_3

    .line 602
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->checkClass(Lorg/apache/tools/ant/Project;)V

    .line 604
    :cond_3
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object p1

    invoke-virtual {p1, v2}, Lorg/apache/tools/ant/ComponentHelper;->addDataTypeDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 611
    :try_start_1
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " A class needed by class "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p3, " cannot be found: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/NoClassDefFoundError;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    .line 613
    new-instance p3, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {p3, p2, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw p3

    :catch_2
    move-exception p1

    .line 607
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " class "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p3, " cannot be found"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    .line 609
    new-instance p3, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {p3, p2, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw p3
    :try_end_1
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_1 .. :try_end_1} :catch_0

    .line 616
    :goto_1
    iget p2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->onError:I

    if-eqz p2, :cond_5

    if-eq p2, v0, :cond_4

    const/4 p3, 0x3

    if-eq p2, p3, :cond_5

    .line 625
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildException;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x4

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Definer;->log(Ljava/lang/String;I)V

    goto :goto_2

    .line 621
    :cond_4
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildException;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p3, "Warning: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Definer;->log(Ljava/lang/String;I)V

    :goto_2
    return-void

    .line 619
    :cond_5
    throw p1
.end method

.method public execute()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 197
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->createLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 199
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->definerSet:Z

    if-nez v1, :cond_2

    .line 204
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getURI()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 211
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getURI()Ljava/lang/String;

    move-result-object v1

    const-string v2, "antlib:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 213
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getURI()Ljava/lang/String;

    move-result-object v1

    .line 214
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Definer;->makeResourceFromURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/Definer;->setResource(Ljava/lang/String;)V

    goto :goto_0

    .line 216
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Only antlib URIs can be located from the URI alone,not the URI "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getURI()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 205
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "name, file or resource attribute of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getTaskName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " is undefined"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 222
    :cond_2
    :goto_0
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->name:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 223
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->classname:Ljava/lang/String;

    if-eqz v2, :cond_3

    .line 228
    invoke-virtual {p0, v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Definer;->addDefinition(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 224
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "classname attribute of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getTaskName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " element "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "is undefined"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 230
    :cond_4
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->classname:Ljava/lang/String;

    if-nez v1, :cond_b

    .line 236
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->file:Ljava/io/File;

    if-eqz v1, :cond_6

    .line 237
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->fileToURL()Ljava/net/URL;

    move-result-object v1

    if-nez v1, :cond_5

    return-void

    .line 241
    :cond_5
    new-instance v2, Lorg/apache/tools/ant/taskdefs/Definer$1;

    invoke-direct {v2, p0, v1}, Lorg/apache/tools/ant/taskdefs/Definer$1;-><init>(Lorg/apache/tools/ant/taskdefs/Definer;Ljava/net/URL;)V

    goto :goto_1

    .line 256
    :cond_6
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Definer;->resourceToURLs(Ljava/lang/ClassLoader;)Ljava/util/Enumeration;

    move-result-object v2

    .line 259
    :goto_1
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 260
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/URL;

    .line 262
    iget v3, p0, Lorg/apache/tools/ant/taskdefs/Definer;->format:I

    .line 263
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, ".xml"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_7

    const/4 v3, 0x1

    :cond_7
    if-nez v3, :cond_8

    .line 268
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Definer;->loadProperties(Ljava/lang/ClassLoader;Ljava/net/URL;)V

    goto :goto_2

    .line 271
    :cond_8
    sget-object v3, Lorg/apache/tools/ant/taskdefs/Definer;->resourceStack:Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;->getStack()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_9

    .line 272
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Warning: Recursive loading of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v4, " ignored"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v4, " at "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v4, " originally loaded at "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    sget-object v4, Lorg/apache/tools/ant/taskdefs/Definer;->resourceStack:Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;

    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;->getStack()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v5}, Lorg/apache/tools/ant/taskdefs/Definer;->log(Ljava/lang/String;I)V

    goto :goto_1

    .line 280
    :cond_9
    :try_start_0
    sget-object v3, Lorg/apache/tools/ant/taskdefs/Definer;->resourceStack:Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;->getStack()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v4

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Definer;->loadAntlib(Ljava/lang/ClassLoader;Ljava/net/URL;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 283
    sget-object v3, Lorg/apache/tools/ant/taskdefs/Definer;->resourceStack:Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;->getStack()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    sget-object v2, Lorg/apache/tools/ant/taskdefs/Definer;->resourceStack:Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Definer$ResourceStack;->getStack()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    throw v0

    :cond_a
    :goto_2
    return-void

    .line 233
    :cond_b
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "You must not specify classname together with file or resource."

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public getClassname()Ljava/lang/String;
    .locals 1

    .line 507
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->classname:Ljava/lang/String;

    return-object v0
.end method

.method public getFile()Ljava/io/File;
    .locals 1

    .line 180
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->file:Ljava/io/File;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 173
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getResource()Ljava/lang/String;
    .locals 1

    .line 187
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->resource:Ljava/lang/String;

    return-object v0
.end method

.method protected loadProperties(Ljava/lang/ClassLoader;Ljava/net/URL;)V
    .locals 4

    const/4 v0, 0x0

    .line 400
    :try_start_0
    invoke-virtual {p2}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v0

    if-nez v0, :cond_0

    .line 402
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Could not load definitions from "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Definer;->log(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 417
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    return-void

    .line 406
    :cond_0
    :try_start_1
    new-instance p2, Ljava/util/Properties;

    invoke-direct {p2}, Ljava/util/Properties;-><init>()V

    .line 407
    invoke-virtual {p2, v0}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 408
    invoke-virtual {p2}, Ljava/util/Properties;->keys()Ljava/util/Enumeration;

    move-result-object v1

    .line 409
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 410
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->name:Ljava/lang/String;

    .line 411
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->name:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->classname:Ljava/lang/String;

    .line 412
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Definer;->name:Ljava/lang/String;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Definer;->classname:Ljava/lang/String;

    invoke-virtual {p0, p1, v2, v3}, Lorg/apache/tools/ant/taskdefs/Definer;->addDefinition(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 417
    :cond_1
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 415
    :try_start_2
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {p2, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 417
    :goto_1
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    throw p1
.end method

.method public setAdaptTo(Ljava/lang/String;)V
    .locals 0

    .line 552
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adaptTo:Ljava/lang/String;

    return-void
.end method

.method protected setAdaptToClass(Ljava/lang/Class;)V
    .locals 0

    .line 563
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adaptToClass:Ljava/lang/Class;

    return-void
.end method

.method public setAdapter(Ljava/lang/String;)V
    .locals 0

    .line 532
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adapter:Ljava/lang/String;

    return-void
.end method

.method protected setAdapterClass(Ljava/lang/Class;)V
    .locals 0

    .line 541
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->adapterClass:Ljava/lang/Class;

    return-void
.end method

.method public setAntlib(Ljava/lang/String;)V
    .locals 3

    .line 476
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->definerSet:Z

    if-eqz v0, :cond_0

    .line 477
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->tooManyDefinitions()V

    :cond_0
    const-string v0, "antlib:"

    .line 479
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 483
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Definer;->setURI(Ljava/lang/String;)V

    .line 484
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x7

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x2e

    const/16 v2, 0x2f

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "/antlib.xml"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->resource:Ljava/lang/String;

    const/4 p1, 0x1

    .line 486
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->definerSet:Z

    return-void

    .line 480
    :cond_1
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Invalid antlib attribute - it must start with antlib:"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setClassname(Ljava/lang/String;)V
    .locals 0

    .line 517
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->classname:Ljava/lang/String;

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .locals 1

    .line 445
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->definerSet:Z

    if-eqz v0, :cond_0

    .line 446
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->tooManyDefinitions()V

    :cond_0
    const/4 v0, 0x1

    .line 448
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->definerSet:Z

    .line 449
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->file:Ljava/io/File;

    return-void
.end method

.method public setFormat(Lorg/apache/tools/ant/taskdefs/Definer$Format;)V
    .locals 0

    .line 166
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Definer$Format;->getIndex()I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->format:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    .line 494
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->definerSet:Z

    if-eqz v0, :cond_0

    .line 495
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->tooManyDefinitions()V

    :cond_0
    const/4 v0, 0x1

    .line 497
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->definerSet:Z

    .line 498
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->name:Ljava/lang/String;

    return-void
.end method

.method public setOnError(Lorg/apache/tools/ant/taskdefs/Definer$OnError;)V
    .locals 0

    .line 158
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Definer$OnError;->getIndex()I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->onError:I

    return-void
.end method

.method public setResource(Ljava/lang/String;)V
    .locals 1

    .line 458
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->definerSet:Z

    if-eqz v0, :cond_0

    .line 459
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Definer;->tooManyDefinitions()V

    :cond_0
    const/4 v0, 0x1

    .line 461
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Definer;->definerSet:Z

    .line 462
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Definer;->resource:Ljava/lang/String;

    return-void
.end method
