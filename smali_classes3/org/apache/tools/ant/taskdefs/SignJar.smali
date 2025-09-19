.class public Lorg/apache/tools/ant/taskdefs/SignJar;
.super Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;
.source "SignJar.java"


# static fields
.field public static final ERROR_BAD_MAP:Ljava/lang/String; = "Cannot map source file to anything sensible: "

.field public static final ERROR_MAPPER_WITHOUT_DEST:Ljava/lang/String; = "The destDir attribute is required if a mapper is set"

.field public static final ERROR_NO_ALIAS:Ljava/lang/String; = "alias attribute must be set"

.field public static final ERROR_NO_STOREPASS:Ljava/lang/String; = "storepass attribute must be set"

.field public static final ERROR_SIGNEDJAR_AND_PATHS:Ljava/lang/String; = "You cannot specify the signed JAR when using paths or filesets"

.field public static final ERROR_TODIR_AND_SIGNEDJAR:Ljava/lang/String; = "\'destdir\' and \'signedjar\' cannot both be set"

.field public static final ERROR_TOO_MANY_MAPPERS:Ljava/lang/String; = "Too many mappers"

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;


# instance fields
.field protected destDir:Ljava/io/File;

.field protected internalsf:Z

.field protected lazy:Z

.field private mapper:Lorg/apache/tools/ant/util/FileNameMapper;

.field private preserveLastModified:Z

.field protected sectionsonly:Z

.field protected sigfile:Ljava/lang/String;

.field protected signedjar:Ljava/io/File;

.field protected tsacert:Ljava/lang/String;

.field protected tsaurl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/SignJar;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;-><init>()V

    return-void
.end method

.method private addTimestampAuthorityCommands(Lorg/apache/tools/ant/taskdefs/ExecTask;)V
    .locals 1

    .line 422
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->tsaurl:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v0, "-tsa"

    .line 423
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 424
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->tsaurl:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 426
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->tsacert:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v0, "-tsacert"

    .line 427
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 428
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->tsacert:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private signOneJar(Ljava/io/File;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    if-nez p2, :cond_0

    move-object p2, p1

    .line 361
    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/SignJar;->isUpToDate(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 365
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    .line 366
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/SignJar;->createJarSigner()Lorg/apache/tools/ant/taskdefs/ExecTask;

    move-result-object v2

    .line 368
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/SignJar;->setCommonOptions(Lorg/apache/tools/ant/taskdefs/ExecTask;)V

    .line 370
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/SignJar;->bindToKeystore(Lorg/apache/tools/ant/taskdefs/ExecTask;)V

    .line 371
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->sigfile:Ljava/lang/String;

    if-eqz v3, :cond_2

    const-string v3, "-sigfile"

    .line 372
    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 373
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->sigfile:Ljava/lang/String;

    .line 374
    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 379
    :cond_2
    invoke-virtual {p1, p2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "-signedjar"

    .line 380
    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 381
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 384
    :cond_3
    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->internalsf:Z

    if-eqz v3, :cond_4

    const-string v3, "-internalsf"

    .line 385
    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 388
    :cond_4
    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->sectionsonly:Z

    if-eqz v3, :cond_5

    const-string v3, "-sectionsonly"

    .line 389
    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 393
    :cond_5
    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/SignJar;->addTimestampAuthorityCommands(Lorg/apache/tools/ant/taskdefs/ExecTask;)V

    .line 396
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 399
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->alias:Ljava/lang/String;

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/SignJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 401
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Signing JAR: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " to "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " as "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->alias:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/SignJar;->log(Ljava/lang/String;)V

    .line 407
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/ExecTask;->execute()V

    .line 410
    iget-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->preserveLastModified:Z

    if-eqz p1, :cond_6

    .line 411
    invoke-virtual {p2, v0, v1}, Ljava/io/File;->setLastModified(J)Z

    :cond_6
    return-void
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/util/FileNameMapper;)V
    .locals 1

    .line 203
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    if-nez v0, :cond_0

    .line 206
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    return-void

    .line 204
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Too many mappers"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public execute()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 260
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->jar:Ljava/io/File;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 261
    :goto_0
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->signedjar:Ljava/io/File;

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 262
    :goto_1
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->destDir:Ljava/io/File;

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    .line 263
    :goto_2
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    if-eqz v5, :cond_3

    const/4 v5, 0x1

    goto :goto_3

    :cond_3
    const/4 v5, 0x0

    :goto_3
    if-nez v0, :cond_5

    .line 265
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/SignJar;->hasResources()Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_4

    .line 266
    :cond_4
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "jar must be set through jar attribute or nested filesets"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 268
    :cond_5
    :goto_4
    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->alias:Ljava/lang/String;

    if-eqz v6, :cond_12

    .line 272
    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->storepass:Ljava/lang/String;

    if-eqz v6, :cond_11

    if-eqz v4, :cond_7

    if-nez v3, :cond_6

    goto :goto_5

    .line 277
    :cond_6
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "\'destdir\' and \'signedjar\' cannot both be set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 281
    :cond_7
    :goto_5
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/SignJar;->hasResources()Z

    move-result v6

    if-eqz v6, :cond_9

    if-nez v3, :cond_8

    goto :goto_6

    .line 282
    :cond_8
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "You cannot specify the signed JAR when using paths or filesets"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    :goto_6
    if-nez v4, :cond_b

    if-nez v5, :cond_a

    goto :goto_7

    .line 288
    :cond_a
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "The destDir attribute is required if a mapper is set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 291
    :cond_b
    :goto_7
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/SignJar;->beginExecution()V

    if-eqz v0, :cond_c

    if-eqz v3, :cond_c

    .line 298
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->jar:Ljava/io/File;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->signedjar:Ljava/io/File;

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/SignJar;->signOneJar(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 339
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/SignJar;->endExecution()V

    return-void

    .line 306
    :cond_c
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/SignJar;->createUnifiedSourcePath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    if-eqz v5, :cond_d

    .line 310
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    goto :goto_8

    .line 313
    :cond_d
    new-instance v3, Lorg/apache/tools/ant/util/IdentityMapper;

    invoke-direct {v3}, Lorg/apache/tools/ant/util/IdentityMapper;-><init>()V

    .line 321
    :goto_8
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 322
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10

    .line 323
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/apache/tools/ant/types/resources/FileResource;

    if-eqz v4, :cond_e

    .line 327
    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->destDir:Ljava/io/File;

    goto :goto_a

    :cond_e
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/resources/FileResource;->getBaseDir()Ljava/io/File;

    move-result-object v6

    .line 330
    :goto_a
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/resources/FileResource;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v7}, Lorg/apache/tools/ant/util/FileNameMapper;->mapFileName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_f

    .line 331
    array-length v8, v7

    if-ne v8, v1, :cond_f

    .line 335
    new-instance v8, Ljava/io/File;

    aget-object v7, v7, v2

    invoke-direct {v8, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 336
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object v5

    invoke-direct {p0, v5, v8}, Lorg/apache/tools/ant/taskdefs/SignJar;->signOneJar(Ljava/io/File;Ljava/io/File;)V

    goto :goto_9

    .line 333
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Cannot map source file to anything sensible: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 339
    :cond_10
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/SignJar;->endExecution()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/SignJar;->endExecution()V

    throw v0

    .line 273
    :cond_11
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "storepass attribute must be set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 269
    :cond_12
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "alias attribute must be set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getMapper()Lorg/apache/tools/ant/util/FileNameMapper;
    .locals 1

    .line 215
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    return-object v0
.end method

.method public getTsacert()Ljava/lang/String;
    .locals 1

    .line 242
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->tsacert:Ljava/lang/String;

    return-object v0
.end method

.method public getTsaurl()Ljava/lang/String;
    .locals 1

    .line 224
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->tsaurl:Ljava/lang/String;

    return-object v0
.end method

.method protected isSigned(Ljava/io/File;)Z
    .locals 1

    .line 483
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->alias:Ljava/lang/String;

    invoke-static {p1, v0}, Lorg/apache/tools/ant/taskdefs/condition/IsSigned;->isSigned(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 486
    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/SignJar;->log(Ljava/lang/String;I)V

    const/4 p1, 0x0

    return p1
.end method

.method protected isUpToDate(Ljava/io/File;Ljava/io/File;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 446
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    move-object p2, p1

    .line 460
    :cond_1
    invoke-virtual {p1, p2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 461
    iget-boolean p2, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->lazy:Z

    if-eqz p2, :cond_2

    .line 463
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/SignJar;->isSigned(Ljava/io/File;)Z

    move-result p1

    return p1

    :cond_2
    return v0

    .line 470
    :cond_3
    sget-object v0, Lorg/apache/tools/ant/taskdefs/SignJar;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/util/FileUtils;->isUpToDate(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    return p1

    :cond_4
    :goto_0
    return v0
.end method

.method public setDestDir(Ljava/io/File;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->destDir:Ljava/io/File;

    return-void
.end method

.method public setInternalsf(Z)V
    .locals 0

    .line 162
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->internalsf:Z

    return-void
.end method

.method public setLazy(Z)V
    .locals 0

    .line 181
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->lazy:Z

    return-void
.end method

.method public setPreserveLastModified(Z)V
    .locals 0

    .line 498
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->preserveLastModified:Z

    return-void
.end method

.method public setSectionsonly(Z)V
    .locals 0

    .line 171
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->sectionsonly:Z

    return-void
.end method

.method public setSigfile(Ljava/lang/String;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->sigfile:Ljava/lang/String;

    return-void
.end method

.method public setSignedjar(Ljava/io/File;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->signedjar:Ljava/io/File;

    return-void
.end method

.method public setTsacert(Ljava/lang/String;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->tsacert:Ljava/lang/String;

    return-void
.end method

.method public setTsaurl(Ljava/lang/String;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/SignJar;->tsaurl:Ljava/lang/String;

    return-void
.end method
