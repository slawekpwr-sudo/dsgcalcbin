.class public Lorg/apache/tools/ant/taskdefs/Jar;
.super Lorg/apache/tools/ant/taskdefs/Zip;
.source "Jar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;,
        Lorg/apache/tools/ant/taskdefs/Jar$FilesetManifestConfig;
    }
.end annotation


# static fields
.field private static final INDEX_NAME:Ljava/lang/String; = "META-INF/INDEX.LIST"

.field private static final JAR_MARKER:[Lorg/apache/tools/zip/ZipExtraField;

.field private static final MANIFEST_NAME:Ljava/lang/String; = "META-INF/MANIFEST.MF"


# instance fields
.field private configuredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

.field private createEmpty:Z

.field private filesetManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

.field private filesetManifestConfig:Lorg/apache/tools/ant/taskdefs/Jar$FilesetManifestConfig;

.field private index:Z

.field private indexJars:Lorg/apache/tools/ant/types/Path;

.field private manifest:Lorg/apache/tools/ant/taskdefs/Manifest;

.field private manifestEncoding:Ljava/lang/String;

.field private manifestFile:Ljava/io/File;

.field private mergeManifestsMain:Z

.field private originalManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

.field private rootEntries:Ljava/util/Vector;

.field private savedConfiguredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

.field private serviceList:Ljava/util/List;

.field private strict:Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Lorg/apache/tools/zip/ZipExtraField;

    .line 160
    invoke-static {}, Lorg/apache/tools/zip/JarMarker;->getInstance()Lorg/apache/tools/zip/JarMarker;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Jar;->JAR_MARKER:[Lorg/apache/tools/zip/ZipExtraField;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 166
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Zip;-><init>()V

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->serviceList:Ljava/util/List;

    const/4 v0, 0x1

    .line 103
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->mergeManifestsMain:Z

    const/4 v0, 0x0

    .line 120
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->index:Z

    .line 126
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->createEmpty:Z

    .line 151
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;

    const-string v1, "ignore"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->strict:Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;

    const-string v0, "jar"

    .line 167
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->archiveType:Ljava/lang/String;

    const-string v0, "create"

    .line 168
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->emptyBehavior:Ljava/lang/String;

    const-string v0, "UTF8"

    .line 169
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Jar;->setEncoding(Ljava/lang/String;)V

    .line 170
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->rootEntries:Ljava/util/Vector;

    return-void
.end method

.method private checkJarSpec()V
    .locals 7

    const-string v0, "line.separator"

    .line 816
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 817
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 818
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->configuredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Manifest;->getMainSection()Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    move-result-object v2

    :goto_0
    const-string v3, "No Implementation-Vendor set."

    const-string v4, "No Implementation-Version set."

    const-string v5, "No Implementation-Title set."

    if-nez v2, :cond_1

    .line 823
    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 824
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 825
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_1
    const-string v6, "Implementation-Title"

    .line 827
    invoke-virtual {v2, v6}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->getAttribute(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;

    move-result-object v6

    if-nez v6, :cond_2

    .line 828
    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    const-string v5, "Implementation-Version"

    .line 830
    invoke-virtual {v2, v5}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->getAttribute(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;

    move-result-object v5

    if-nez v5, :cond_3

    .line 831
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    const-string v4, "Implementation-Vendor"

    .line 833
    invoke-virtual {v2, v4}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->getAttribute(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;

    move-result-object v2

    if-nez v2, :cond_4

    .line 834
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 838
    :cond_4
    :goto_1
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    if-lez v2, :cond_6

    .line 839
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "Location: "

    .line 840
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 841
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 842
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->strict:Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v2, "fail"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 845
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->strict:Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;->getLogLevel()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    goto :goto_2

    .line 843
    :cond_5
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    :cond_6
    :goto_2
    return-void
.end method

.method private createIndexList(Lorg/apache/tools/zip/ZipOutputStream;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 523
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 525
    new-instance v1, Ljava/io/PrintWriter;

    new-instance v2, Ljava/io/OutputStreamWriter;

    const-string v3, "UTF8"

    invoke-direct {v2, v0, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    const-string v2, "JarIndex-Version: 1.0"

    .line 529
    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 530
    invoke-virtual {v1}, Ljava/io/PrintWriter;->println()V

    .line 533
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->zipFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 535
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Jar;->addedDirs:Ljava/util/Hashtable;

    invoke-virtual {v3}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Jar;->rootEntries:Ljava/util/Vector;

    invoke-virtual {p0, v2, v3, v1}, Lorg/apache/tools/ant/taskdefs/Jar;->writeIndexLikeList(Ljava/util/List;Ljava/util/List;Ljava/io/PrintWriter;)V

    .line 537
    invoke-virtual {v1}, Ljava/io/PrintWriter;->println()V

    .line 539
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->indexJars:Lorg/apache/tools/ant/types/Path;

    if-eqz v2, :cond_3

    .line 540
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->createManifest()Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object v2

    .line 541
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Manifest;->getMainSection()Lorg/apache/tools/ant/taskdefs/Manifest$Section;

    move-result-object v2

    const-string v3, "Class-Path"

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/taskdefs/Manifest$Section;->getAttribute(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    .line 544
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;->getValue()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 545
    new-instance v3, Ljava/util/StringTokenizer;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Manifest$Attribute;->getValue()Ljava/lang/String;

    move-result-object v2

    const-string v5, " "

    invoke-direct {v3, v2, v5}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 547
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v5, 0x0

    .line 549
    :goto_0
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v6, v5, 0x1

    .line 550
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v5

    move v5, v6

    goto :goto_0

    :cond_0
    move-object v2, v3

    .line 553
    :cond_1
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Jar;->indexJars:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Path;->list()[Ljava/lang/String;

    move-result-object v3

    .line 554
    :goto_1
    array-length v5, v3

    if-ge v4, v5, :cond_3

    .line 555
    aget-object v5, v3, v4

    invoke-static {v5, v2}, Lorg/apache/tools/ant/taskdefs/Jar;->findJarName(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 557
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 558
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 559
    aget-object v8, v3, v4

    invoke-static {v8, v6, v7}, Lorg/apache/tools/ant/taskdefs/Jar;->grabFilesAndDirs(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 560
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v9

    add-int/2addr v8, v9

    if-lez v8, :cond_2

    .line 561
    invoke-virtual {v1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 562
    invoke-virtual {p0, v6, v7, v1}, Lorg/apache/tools/ant/taskdefs/Jar;->writeIndexLikeList(Ljava/util/List;Ljava/util/List;Ljava/io/PrintWriter;)V

    .line 563
    invoke-virtual {v1}, Ljava/io/PrintWriter;->println()V

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 569
    :cond_3
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 570
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 572
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const/4 v11, 0x0

    const v12, 0x81a4

    const-string v8, "META-INF/INDEX.LIST"

    move-object v5, p0

    move-object v7, p1

    invoke-super/range {v5 .. v12}, Lorg/apache/tools/ant/taskdefs/Zip;->zipFile(Ljava/io/InputStream;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;JLjava/io/File;I)V

    return-void
.end method

.method private createManifest()Lorg/apache/tools/ant/taskdefs/Manifest;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 439
    :try_start_0
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/Manifest;->getDefaultManifest()Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object v1

    .line 441
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    if-nez v2, :cond_0

    .line 442
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestFile:Ljava/io/File;

    if-eqz v2, :cond_0

    .line 445
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestFile:Ljava/io/File;

    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/Jar;->getManifest(Ljava/io/File;)Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    .line 457
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->isInUpdateMode()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 458
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->originalManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/taskdefs/Manifest;->merge(Lorg/apache/tools/ant/taskdefs/Manifest;)V

    .line 460
    :cond_1
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->filesetManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/taskdefs/Manifest;->merge(Lorg/apache/tools/ant/taskdefs/Manifest;)V

    .line 461
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->configuredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/taskdefs/Manifest;->merge(Lorg/apache/tools/ant/taskdefs/Manifest;)V

    .line 462
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/Jar;->mergeManifestsMain:Z

    if-nez v3, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v1, v2, v3}, Lorg/apache/tools/ant/taskdefs/Manifest;->merge(Lorg/apache/tools/ant/taskdefs/Manifest;Z)V
    :try_end_0
    .catch Lorg/apache/tools/ant/taskdefs/ManifestException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    .line 467
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Manifest is invalid: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/ManifestException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v0}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    .line 468
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    const-string v3, "Invalid Manifest"

    invoke-direct {v0, v3, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method private filesetManifest(Ljava/io/File;Ljava/io/InputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 607
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestFile:Ljava/io/File;

    const-string v1, "Unsupported encoding while reading manifest: "

    const/4 v2, 0x3

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 610
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Found manifest "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    if-eqz p2, :cond_1

    .line 614
    :try_start_0
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestEncoding:Ljava/lang/String;

    if-nez p1, :cond_0

    .line 615
    new-instance p1, Ljava/io/InputStreamReader;

    invoke-direct {p1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    goto :goto_0

    .line 617
    :cond_0
    new-instance p1, Ljava/io/InputStreamReader;

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestEncoding:Ljava/lang/String;

    invoke-direct {p1, p2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 619
    :goto_0
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->getManifest(Ljava/io/Reader;)Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    goto/16 :goto_3

    .line 621
    :cond_1
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->getManifest(Ljava/io/File;)Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifest:Lorg/apache/tools/ant/taskdefs/Manifest;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :catch_0
    move-exception p1

    .line 624
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 627
    :cond_2
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->filesetManifestConfig:Lorg/apache/tools/ant/taskdefs/Jar$FilesetManifestConfig;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Jar$FilesetManifestConfig;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v3, "skip"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 630
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Found manifest to merge in file "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    if-eqz p2, :cond_4

    .line 637
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestEncoding:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 638
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    goto :goto_1

    .line 640
    :cond_3
    new-instance v0, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestEncoding:Ljava/lang/String;

    invoke-direct {v0, p2, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 642
    :goto_1
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Jar;->getManifest(Ljava/io/Reader;)Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object p2

    goto :goto_2

    .line 644
    :cond_4
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->getManifest(Ljava/io/File;)Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object p2

    .line 647
    :goto_2
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->filesetManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    if-nez v0, :cond_5

    .line 648
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->filesetManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    goto :goto_3

    .line 650
    :cond_5
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->filesetManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/taskdefs/Manifest;->merge(Lorg/apache/tools/ant/taskdefs/Manifest;)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/apache/tools/ant/taskdefs/ManifestException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception p2

    .line 656
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Manifest in file "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p1, " is invalid: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Lorg/apache/tools/ant/taskdefs/ManifestException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    .line 658
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v0

    const-string v1, "Invalid Manifest"

    invoke-direct {p1, v1, p2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw p1

    :catch_2
    move-exception p1

    .line 653
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_6
    :goto_3
    return-void
.end method

.method protected static findJarName(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-nez p1, :cond_0

    .line 954
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 956
    :cond_0
    sget-char v0, Ljava/io/File;->separatorChar:C

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 957
    new-instance v0, Ljava/util/TreeMap;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Jar$1;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/Jar$1;-><init>()V

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    const/4 v1, 0x0

    .line 968
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_4

    .line 969
    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 970
    aget-object v2, p1, v1

    aget-object v3, p1, v1

    invoke-virtual {v0, v2, v3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 972
    :cond_1
    aget-object v2, p1, v1

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 973
    aget-object v4, p1, v1

    :goto_1
    const/4 v5, -0x1

    if-le v2, v5, :cond_3

    add-int/lit8 v2, v2, 0x1

    .line 975
    invoke-virtual {v4, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 976
    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 977
    aget-object v2, p1, v1

    invoke-virtual {v0, v4, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 980
    :cond_2
    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 985
    :cond_4
    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result p0

    if-nez p0, :cond_5

    const/4 p0, 0x0

    goto :goto_3

    :cond_5
    invoke-virtual {v0}, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :goto_3
    return-object p0
.end method

.method private getManifest(Ljava/io/File;)Lorg/apache/tools/ant/taskdefs/Manifest;
    .locals 5

    const/4 v0, 0x0

    .line 274
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 275
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestEncoding:Ljava/lang/String;

    if-nez v2, :cond_0

    .line 276
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    :goto_0
    move-object v0, v2

    goto :goto_1

    .line 278
    :cond_0
    new-instance v2, Ljava/io/InputStreamReader;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestEncoding:Ljava/lang/String;

    invoke-direct {v2, v1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    goto :goto_0

    .line 280
    :goto_1
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Jar;->getManifest(Ljava/io/Reader;)Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception v1

    .line 285
    :try_start_1
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Unable to read manifest file: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p1, " ("

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, ")"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_1
    move-exception p1

    .line 282
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Unsupported encoding while reading manifest: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 291
    :goto_2
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V

    .line 289
    throw p1
.end method

.method private getManifest(Ljava/io/Reader;)Lorg/apache/tools/ant/taskdefs/Manifest;
    .locals 3

    .line 331
    :try_start_0
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Manifest;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/taskdefs/Manifest;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Lorg/apache/tools/ant/taskdefs/ManifestException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 337
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Unable to read manifest file ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 333
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Manifest is invalid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/ManifestException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    .line 334
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Invalid Manifest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, p1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method private getManifestFromJar(Ljava/io/File;)Lorg/apache/tools/ant/taskdefs/Manifest;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 302
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 306
    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p1

    .line 307
    :cond_0
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 308
    invoke-interface {p1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipEntry;

    .line 309
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "META-INF/MANIFEST.MF"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 310
    new-instance p1, Ljava/io/InputStreamReader;

    invoke-virtual {v1, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-direct {p1, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 312
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->getManifest(Ljava/io/Reader;)Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 319
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    return-object p1

    :cond_1
    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    return-object v0

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_2

    :try_start_4
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 317
    :catch_2
    :cond_2
    throw p1
.end method

.method protected static grabFilesAndDirs(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "/"

    const/4 v1, 0x0

    .line 1003
    :try_start_0
    new-instance v2, Lorg/apache/tools/zip/ZipFile;

    const-string v3, "utf-8"

    invoke-direct {v2, p0, v3}, Lorg/apache/tools/zip/ZipFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1004
    :try_start_1
    invoke-virtual {v2}, Lorg/apache/tools/zip/ZipFile;->getEntries()Ljava/util/Enumeration;

    move-result-object p0

    .line 1005
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1006
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1007
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/zip/ZipEntry;

    .line 1009
    invoke-virtual {v3}, Lorg/apache/tools/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "META-INF/"

    .line 1012
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 1013
    invoke-virtual {v3}, Lorg/apache/tools/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1014
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1015
    :cond_1
    invoke-virtual {v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v5, -0x1

    if-ne v3, v5, :cond_2

    .line 1016
    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    .line 1022
    invoke-virtual {v4, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1027
    :cond_3
    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1030
    invoke-virtual {v2}, Lorg/apache/tools/zip/ZipFile;->close()V

    return-void

    :catchall_0
    move-exception p0

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object v2, v1

    :goto_1
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lorg/apache/tools/zip/ZipFile;->close()V

    .line 1029
    :cond_4
    throw p0
.end method

.method private writeManifest(Lorg/apache/tools/zip/ZipOutputStream;Lorg/apache/tools/ant/taskdefs/Manifest;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 474
    invoke-virtual {p2}, Lorg/apache/tools/ant/taskdefs/Manifest;->getWarnings()Ljava/util/Enumeration;

    move-result-object v0

    .line 475
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 476
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Manifest warning: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    const/16 v7, 0x41ed

    .line 480
    sget-object v8, Lorg/apache/tools/ant/taskdefs/Jar;->JAR_MARKER:[Lorg/apache/tools/zip/ZipExtraField;

    const-string v6, "META-INF/"

    move-object v3, p0

    move-object v5, p1

    invoke-virtual/range {v3 .. v8}, Lorg/apache/tools/ant/taskdefs/Jar;->zipDir(Ljava/io/File;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;I[Lorg/apache/tools/zip/ZipExtraField;)V

    .line 483
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 484
    new-instance v1, Ljava/io/OutputStreamWriter;

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 485
    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 486
    invoke-virtual {p2, v2}, Lorg/apache/tools/ant/taskdefs/Manifest;->write(Ljava/io/PrintWriter;)V

    .line 487
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V

    .line 489
    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    invoke-direct {v4, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 491
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v9, 0x0

    const v10, 0x81a4

    const-string v6, "META-INF/MANIFEST.MF"

    invoke-super/range {v3 .. v10}, Lorg/apache/tools/ant/taskdefs/Zip;->zipFile(Ljava/io/InputStream;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;JLjava/io/File;I)V

    .line 494
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/Zip;->initZipOutputStream(Lorg/apache/tools/zip/ZipOutputStream;)V

    return-void
.end method

.method private writeServices(Lorg/apache/tools/zip/ZipOutputStream;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 408
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->serviceList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 409
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 410
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/spi/Service;

    .line 412
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/spi/Service;->getAsStream()Ljava/io/InputStream;

    move-result-object v3

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "META-INF/services/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/spi/Service;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const/4 v8, 0x0

    const v9, 0x81a4

    move-object v2, p0

    move-object v4, p1

    invoke-super/range {v2 .. v9}, Lorg/apache/tools/ant/taskdefs/Zip;->zipFile(Ljava/io/InputStream;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;JLjava/io/File;I)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public addConfiguredIndexJars(Lorg/apache/tools/ant/types/Path;)V
    .locals 2

    .line 384
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->indexJars:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 385
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->indexJars:Lorg/apache/tools/ant/types/Path;

    .line 387
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->indexJars:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    return-void
.end method

.method public addConfiguredManifest(Lorg/apache/tools/ant/taskdefs/Manifest;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/taskdefs/ManifestException;
        }
    .end annotation

    .line 244
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->configuredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    if-nez v0, :cond_0

    .line 245
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->configuredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    goto :goto_0

    .line 247
    :cond_0
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Manifest;->merge(Lorg/apache/tools/ant/taskdefs/Manifest;)V

    .line 249
    :goto_0
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->configuredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->savedConfiguredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    return-void
.end method

.method public addConfiguredService(Lorg/apache/tools/ant/types/spi/Service;)V
    .locals 1

    .line 397
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/spi/Service;->check()V

    .line 398
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->serviceList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addMetainf(Lorg/apache/tools/ant/types/ZipFileSet;)V
    .locals 1

    const-string v0, "META-INF/"

    .line 374
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/ZipFileSet;->setPrefix(Ljava/lang/String;)V

    .line 375
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/Zip;->addFileset(Lorg/apache/tools/ant/types/FileSet;)V

    return-void
.end method

.method protected cleanUp()V
    .locals 2

    .line 796
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/Zip;->cleanUp()V

    .line 797
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->checkJarSpec()V

    .line 800
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->doubleFilePass:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->skipWriting:Z

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    .line 801
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    .line 802
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->savedConfiguredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->configuredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    .line 803
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->filesetManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    .line 804
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->originalManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    .line 806
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->rootEntries:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    return-void
.end method

.method protected createEmptyZip(Ljava/io/File;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 747
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->createEmpty:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 751
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->emptyBehavior:Ljava/lang/String;

    const-string v2, "skip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, " archive "

    if-eqz v0, :cond_1

    .line 752
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Warning: skipping "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Jar;->archiveType:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p1, " because no files were included."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    return v1

    .line 756
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->emptyBehavior:Ljava/lang/String;

    const-string v3, "fail"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 765
    :try_start_0
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Building MANIFEST-only jar: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getDestFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;)V

    .line 767
    new-instance v2, Lorg/apache/tools/zip/ZipOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getDestFile()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Lorg/apache/tools/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 769
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getEncoding()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/apache/tools/zip/ZipOutputStream;->setEncoding(Ljava/lang/String;)V

    .line 770
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->isCompress()Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 p1, 0x8

    .line 771
    invoke-virtual {v2, p1}, Lorg/apache/tools/zip/ZipOutputStream;->setMethod(I)V

    goto :goto_0

    .line 773
    :cond_2
    invoke-virtual {v2, v0}, Lorg/apache/tools/zip/ZipOutputStream;->setMethod(I)V

    .line 775
    :goto_0
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/Jar;->initZipOutputStream(Lorg/apache/tools/zip/ZipOutputStream;)V

    .line 776
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/Jar;->finalizeZipOutputStream(Lorg/apache/tools/zip/ZipOutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 786
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 784
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->createEmpty:Z

    return v1

    :catchall_0
    move-exception p1

    move-object v1, p1

    move-object p1, v2

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v1, p1

    move-object p1, v2

    goto :goto_1

    :catchall_1
    move-exception v1

    goto :goto_2

    :catch_1
    move-exception v1

    .line 778
    :goto_1
    :try_start_2
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Could not create almost empty JAR archive ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v4

    invoke-direct {v2, v3, v1, v4}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 784
    :goto_2
    invoke-static {p1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->createEmpty:Z

    .line 783
    throw v1

    .line 757
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Cannot create "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Jar;->archiveType:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p1, ": no files were included."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method protected finalizeZipOutputStream(Lorg/apache/tools/zip/ZipOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 507
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->index:Z

    if-eqz v0, :cond_0

    .line 508
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->createIndexList(Lorg/apache/tools/zip/ZipOutputStream;)V

    :cond_0
    return-void
.end method

.method protected getResourcesToAdd([Lorg/apache/tools/ant/types/ResourceCollection;Ljava/io/File;Z)Lorg/apache/tools/ant/taskdefs/Zip$ArchiveState;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 706
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 711
    :try_start_0
    invoke-direct {p0, p2}, Lorg/apache/tools/ant/taskdefs/Jar;->getManifestFromJar(Ljava/io/File;)Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->originalManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    .line 712
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->originalManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    const/4 v2, 0x3

    if-nez v0, :cond_0

    const-string p3, "Updating jar since the current jar has no manifest"

    .line 713
    invoke-virtual {p0, p3, v2}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 717
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->createManifest()Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object v0

    .line 718
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Jar;->originalManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    invoke-virtual {v0, v3}, Lorg/apache/tools/ant/taskdefs/Manifest;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string p3, "Updating jar since jar manifest has changed"

    .line 719
    invoke-virtual {p0, p3, v2}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    move v1, p3

    goto :goto_0

    :catchall_0
    move-exception p3

    .line 725
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "error while reading original manifest in file: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3, v1}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    .line 736
    :cond_2
    :goto_0
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->createEmpty:Z

    .line 737
    invoke-super {p0, p1, p2, v1}, Lorg/apache/tools/ant/taskdefs/Zip;->getResourcesToAdd([Lorg/apache/tools/ant/types/ResourceCollection;Ljava/io/File;Z)Lorg/apache/tools/ant/taskdefs/Zip$ArchiveState;

    move-result-object p1

    return-object p1
.end method

.method protected initZipOutputStream(Lorg/apache/tools/zip/ZipOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 429
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->skipWriting:Z

    if-nez v0, :cond_0

    .line 430
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->createManifest()Lorg/apache/tools/ant/taskdefs/Manifest;

    move-result-object v0

    .line 431
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Jar;->writeManifest(Lorg/apache/tools/zip/ZipOutputStream;Lorg/apache/tools/ant/taskdefs/Manifest;)V

    .line 432
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->writeServices(Lorg/apache/tools/zip/ZipOutputStream;)V

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 2

    .line 858
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/Zip;->reset()V

    const-string v0, "create"

    .line 859
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->emptyBehavior:Ljava/lang/String;

    const/4 v0, 0x0

    .line 860
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->configuredManifest:Lorg/apache/tools/ant/taskdefs/Manifest;

    .line 861
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->filesetManifestConfig:Lorg/apache/tools/ant/taskdefs/Jar$FilesetManifestConfig;

    const/4 v1, 0x0

    .line 862
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->mergeManifestsMain:Z

    .line 863
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestFile:Ljava/io/File;

    .line 864
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->index:Z

    return-void
.end method

.method public setFilesetmanifest(Lorg/apache/tools/ant/taskdefs/Jar$FilesetManifestConfig;)V
    .locals 1

    .line 357
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->filesetManifestConfig:Lorg/apache/tools/ant/taskdefs/Jar$FilesetManifestConfig;

    .line 358
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Jar$FilesetManifestConfig;->getValue()Ljava/lang/String;

    move-result-object p1

    const-string v0, "merge"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->mergeManifestsMain:Z

    .line 360
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->filesetManifestConfig:Lorg/apache/tools/ant/taskdefs/Jar$FilesetManifestConfig;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Jar$FilesetManifestConfig;->getValue()Ljava/lang/String;

    move-result-object p1

    const-string v0, "skip"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 363
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->doubleFilePass:Z

    :cond_0
    return-void
.end method

.method public setIndex(Z)V
    .locals 0

    .line 223
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->index:Z

    return-void
.end method

.method public setJarfile(Ljava/io/File;)V
    .locals 0

    .line 214
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->setDestFile(Ljava/io/File;)V

    return-void
.end method

.method public setManifest(Ljava/io/File;)V
    .locals 3

    .line 260
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 265
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestFile:Ljava/io/File;

    return-void

    .line 261
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Manifest file: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p1, " does not exist."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public setManifestEncoding(Ljava/lang/String;)V
    .locals 0

    .line 232
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->manifestEncoding:Ljava/lang/String;

    return-void
.end method

.method public setStrict(Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->strict:Lorg/apache/tools/ant/taskdefs/Jar$StrictMode;

    return-void
.end method

.method public setWhenempty(Lorg/apache/tools/ant/taskdefs/Zip$WhenEmpty;)V
    .locals 1

    const-string p1, "JARs are never empty, they contain at least a manifest file"

    const/4 v0, 0x1

    .line 179
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    return-void
.end method

.method public setWhenmanifestonly(Lorg/apache/tools/ant/taskdefs/Zip$WhenEmpty;)V
    .locals 0

    .line 194
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Zip$WhenEmpty;->getValue()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Jar;->emptyBehavior:Ljava/lang/String;

    return-void
.end method

.method protected final writeIndexLikeList(Ljava/util/List;Ljava/util/List;Ljava/io/PrintWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 896
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 897
    invoke-static {p2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 898
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 899
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 900
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/16 v1, 0x5c

    const/16 v2, 0x2f

    .line 903
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const-string v1, "./"

    .line 904
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    .line 905
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_0
    :goto_1
    const-string v1, "/"

    .line 907
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    .line 908
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 910
    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    const/4 v2, 0x0

    .line 912
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_2
    const-string v1, "META-INF"

    .line 918
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    .line 922
    :cond_3
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 925
    :cond_4
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 926
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 927
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_2

    :cond_5
    return-void
.end method

.method protected zipFile(Ljava/io/InputStream;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;JLjava/io/File;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "META-INF/MANIFEST.MF"

    .line 590
    invoke-virtual {v0, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 591
    iget-boolean p2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->doubleFilePass:Z

    if-eqz p2, :cond_0

    iget-boolean p2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->skipWriting:Z

    if-eqz p2, :cond_4

    .line 592
    :cond_0
    invoke-direct {p0, p6, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->filesetManifest(Ljava/io/File;Ljava/io/InputStream;)V

    goto :goto_0

    :cond_1
    const-string v0, "META-INF/INDEX.LIST"

    .line 594
    invoke-virtual {v0, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->index:Z

    if-eqz v0, :cond_2

    .line 595
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string p2, "Warning: selected "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/Jar;->archiveType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p2, " files include a META-INF/INDEX.LIST which will"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p2, " be replaced by a newly generated one."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Jar;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 599
    :cond_2
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->index:Z

    if-eqz v0, :cond_3

    const-string v0, "/"

    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_3

    .line 600
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Jar;->rootEntries:Ljava/util/Vector;

    invoke-virtual {v0, p3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 602
    :cond_3
    invoke-super/range {p0 .. p7}, Lorg/apache/tools/ant/taskdefs/Zip;->zipFile(Ljava/io/InputStream;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;JLjava/io/File;I)V

    :cond_4
    :goto_0
    return-void
.end method
