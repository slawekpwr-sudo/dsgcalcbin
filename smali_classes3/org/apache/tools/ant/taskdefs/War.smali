.class public Lorg/apache/tools/ant/taskdefs/War;
.super Lorg/apache/tools/ant/taskdefs/Jar;
.source "War.java"


# static fields
.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field private static final XML_DESCRIPTOR_PATH:Ljava/lang/String; = "WEB-INF/web.xml"

.field private static final XML_DESCRIPTOR_PATH_LC:Ljava/lang/String;


# instance fields
.field private addedWebXmlFile:Ljava/io/File;

.field private deploymentDescriptor:Ljava/io/File;

.field private needxmlfile:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 61
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/War;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    .line 65
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v1, "WEB-INF/web.xml"

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/War;->XML_DESCRIPTOR_PATH_LC:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 70
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Jar;-><init>()V

    const/4 v0, 0x1

    .line 58
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/War;->needxmlfile:Z

    const-string v0, "war"

    .line 71
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/War;->archiveType:Ljava/lang/String;

    const-string v0, "create"

    .line 72
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/War;->emptyBehavior:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addClasses(Lorg/apache/tools/ant/types/ZipFileSet;)V
    .locals 1

    const-string v0, "WEB-INF/classes/"

    .line 133
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/ZipFileSet;->setPrefix(Ljava/lang/String;)V

    .line 134
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->addFileset(Lorg/apache/tools/ant/types/FileSet;)V

    return-void
.end method

.method public addLib(Lorg/apache/tools/ant/types/ZipFileSet;)V
    .locals 1

    const-string v0, "WEB-INF/lib/"

    .line 123
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/ZipFileSet;->setPrefix(Ljava/lang/String;)V

    .line 124
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->addFileset(Lorg/apache/tools/ant/types/FileSet;)V

    return-void
.end method

.method public addWebinf(Lorg/apache/tools/ant/types/ZipFileSet;)V
    .locals 1

    const-string v0, "WEB-INF/"

    .line 143
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/ZipFileSet;->setPrefix(Ljava/lang/String;)V

    .line 144
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->addFileset(Lorg/apache/tools/ant/types/FileSet;)V

    return-void
.end method

.method protected cleanUp()V
    .locals 2

    .line 219
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/War;->addedWebXmlFile:Ljava/io/File;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/War;->deploymentDescriptor:Ljava/io/File;

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/War;->needxmlfile:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/War;->isInUpdateMode()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/War;->hasUpdatedFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No WEB-INF/web.xml file was added.\nIf this is your intent, set needxmlfile=\'false\' "

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 227
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/War;->addedWebXmlFile:Ljava/io/File;

    .line 228
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/Jar;->cleanUp()V

    return-void
.end method

.method protected initZipOutputStream(Lorg/apache/tools/zip/ZipOutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 156
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->initZipOutputStream(Lorg/apache/tools/zip/ZipOutputStream;)V

    return-void
.end method

.method public setNeedxmlfile(Z)V
    .locals 0

    .line 113
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/War;->needxmlfile:Z

    return-void
.end method

.method public setWarfile(Ljava/io/File;)V
    .locals 0

    .line 84
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/War;->setDestFile(Ljava/io/File;)V

    return-void
.end method

.method public setWebxml(Ljava/io/File;)V
    .locals 2

    .line 93
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/War;->deploymentDescriptor:Ljava/io/File;

    .line 94
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/War;->deploymentDescriptor:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 101
    new-instance p1, Lorg/apache/tools/ant/types/ZipFileSet;

    invoke-direct {p1}, Lorg/apache/tools/ant/types/ZipFileSet;-><init>()V

    .line 102
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/War;->deploymentDescriptor:Ljava/io/File;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/ZipFileSet;->setFile(Ljava/io/File;)V

    const-string v0, "WEB-INF/web.xml"

    .line 103
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/ZipFileSet;->setFullpath(Ljava/lang/String;)V

    .line 104
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/Jar;->addFileset(Lorg/apache/tools/ant/types/FileSet;)V

    return-void

    .line 95
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Deployment descriptor: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/War;->deploymentDescriptor:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, " does not exist."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected zipFile(Ljava/io/File;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p3, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 184
    sget-object v1, Lorg/apache/tools/ant/taskdefs/War;->XML_DESCRIPTOR_PATH_LC:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 186
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/War;->addedWebXmlFile:Ljava/io/File;

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 190
    sget-object v3, Lorg/apache/tools/ant/taskdefs/War;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v3, v0, p1}, Lorg/apache/tools/ant/util/FileUtils;->fileNameEquals(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 191
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Warning: selected "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/War;->archiveType:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, " files include a second "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "WEB-INF/web.xml"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, " which will be ignored.\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "The duplicate entry is at "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const-string v3, "The file that will be used is "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/War;->addedWebXmlFile:Ljava/io/File;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/War;->log(Ljava/lang/String;I)V

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    .line 201
    :cond_1
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/War;->addedWebXmlFile:Ljava/io/File;

    .line 205
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/War;->deploymentDescriptor:Ljava/io/File;

    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 209
    invoke-super {p0, p1, p2, p3, p4}, Lorg/apache/tools/ant/taskdefs/Jar;->zipFile(Ljava/io/File;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;I)V

    :cond_3
    return-void
.end method
