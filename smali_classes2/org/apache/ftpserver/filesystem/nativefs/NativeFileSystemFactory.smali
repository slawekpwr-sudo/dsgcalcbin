.class public Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;
.super Ljava/lang/Object;
.source "NativeFileSystemFactory.java"

# interfaces
.implements Lorg/apache/ftpserver/ftplet/FileSystemFactory;


# instance fields
.field private final LOG:Lorg/slf4j/Logger;

.field private caseInsensitive:Z

.field private createHome:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const-class v0, Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;

    .line 40
    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;->LOG:Lorg/slf4j/Logger;

    return-void
.end method


# virtual methods
.method public createFileSystemView(Lorg/apache/ftpserver/ftplet/User;)Lorg/apache/ftpserver/ftplet/FileSystemView;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/ftpserver/ftplet/FtpException;
        }
    .end annotation

    .line 85
    monitor-enter p1

    .line 87
    :try_start_0
    iget-boolean v0, p0, Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;->createHome:Z

    if-eqz v0, :cond_2

    .line 88
    invoke-interface {p1}, Lorg/apache/ftpserver/ftplet/User;->getHomeDirectory()Ljava/lang/String;

    move-result-object v0

    .line 89
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 90
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_1

    .line 94
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 95
    :cond_0
    iget-object v1, p0, Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;->LOG:Lorg/slf4j/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot create user home :: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    .line 96
    new-instance v1, Lorg/apache/ftpserver/ftplet/FtpException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot create user home :: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/apache/ftpserver/ftplet/FtpException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 91
    :cond_1
    iget-object v1, p0, Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;->LOG:Lorg/slf4j/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Not a directory :: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    .line 92
    new-instance v1, Lorg/apache/ftpserver/ftplet/FtpException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Not a directory :: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/apache/ftpserver/ftplet/FtpException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 101
    :cond_2
    :goto_0
    new-instance v0, Lorg/apache/ftpserver/filesystem/nativefs/impl/NativeFileSystemView;

    iget-boolean v1, p0, Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;->caseInsensitive:Z

    invoke-direct {v0, p1, v1}, Lorg/apache/ftpserver/filesystem/nativefs/impl/NativeFileSystemView;-><init>(Lorg/apache/ftpserver/ftplet/User;Z)V

    .line 103
    monitor-exit p1

    return-object v0

    :catchall_0
    move-exception v0

    .line 104
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public isCaseInsensitive()Z
    .locals 1

    .line 69
    iget-boolean v0, p0, Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;->caseInsensitive:Z

    return v0
.end method

.method public isCreateHome()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;->createHome:Z

    return v0
.end method

.method public setCaseInsensitive(Z)V
    .locals 0

    .line 78
    iput-boolean p1, p0, Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;->caseInsensitive:Z

    return-void
.end method

.method public setCreateHome(Z)V
    .locals 0

    .line 60
    iput-boolean p1, p0, Lorg/apache/ftpserver/filesystem/nativefs/NativeFileSystemFactory;->createHome:Z

    return-void
.end method
