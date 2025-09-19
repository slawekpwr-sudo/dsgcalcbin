.class public Lcom/yanhua/femv2/utils/ToolsStorage;
.super Ljava/lang/Object;
.source "ToolsStorage.java"


# static fields
.field public static ERROR_NODIRECTORY:Ljava/lang/String; = "directory not found"

.field public static ERROR_NONE:Ljava/lang/String; = "no error"

.field public static ERROR_UNENOUTHSPACE:Ljava/lang/String; = "no space"

.field public static ERROR_UNWRITABLE:Ljava/lang/String; = "unwritable"

.field private static classStorageDirectory:Lcom/yanhua/femv2/utils/ToolsStorage;


# instance fields
.field private checked:Z

.field private hasStorageDir:Z

.field private lastErrorString:Ljava/lang/String;

.field private minBlockSize:J

.field private storageDir:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z

    .line 36
    iput-boolean v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->checked:Z

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->minBlockSize:J

    return-void
.end method

.method private checkDir(Ljava/lang/String;J)Z
    .locals 7

    .line 230
    new-instance v0, Ljava/io/File;

    const-string v1, "test.txt"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 233
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 234
    sget-object v0, Lcom/yanhua/femv2/utils/ToolsStorage;->ERROR_NODIRECTORY:Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->lastErrorString:Ljava/lang/String;

    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u76ee\u5f55\u4e0d\u5b58\u5728:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/utils/ToolsStorage;->log(Ljava/lang/String;)V

    .line 238
    :cond_0
    new-instance v0, Landroid/os/StatFs;

    invoke-direct {v0, p1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 239
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result p1

    int-to-long v1, p1

    .line 240
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result p1

    const/4 v0, 0x1

    const-wide/16 v3, 0x400

    cmp-long v5, p2, v3

    if-gtz v5, :cond_1

    cmp-long v5, v1, v3

    if-ltz v5, :cond_1

    if-lt p1, v0, :cond_1

    .line 243
    sget-object p1, Lcom/yanhua/femv2/utils/ToolsStorage;->ERROR_NONE:Ljava/lang/String;

    iput-object p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->lastErrorString:Ljava/lang/String;

    return v0

    .line 248
    :cond_1
    div-long/2addr v1, v3

    int-to-long v5, p1

    mul-long v1, v1, v5

    .line 249
    div-long/2addr p2, v3

    cmp-long p1, v1, p2

    if-ltz p1, :cond_2

    .line 251
    sget-object p1, Lcom/yanhua/femv2/utils/ToolsStorage;->ERROR_NONE:Ljava/lang/String;

    iput-object p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->lastErrorString:Ljava/lang/String;

    return v0

    .line 254
    :cond_2
    sget-object p1, Lcom/yanhua/femv2/utils/ToolsStorage;->ERROR_UNENOUTHSPACE:Ljava/lang/String;

    iput-object p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->lastErrorString:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 257
    sget-object p2, Lcom/yanhua/femv2/utils/ToolsStorage;->ERROR_UNWRITABLE:Ljava/lang/String;

    iput-object p2, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->lastErrorString:Ljava/lang/String;

    .line 258
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 259
    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/utils/ToolsStorage;->log(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public static declared-synchronized getClassStorageDirectory(Z)Lcom/yanhua/femv2/utils/ToolsStorage;
    .locals 2

    const-class v0, Lcom/yanhua/femv2/utils/ToolsStorage;

    monitor-enter v0

    .line 53
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/utils/ToolsStorage;->classStorageDirectory:Lcom/yanhua/femv2/utils/ToolsStorage;

    if-nez v1, :cond_0

    .line 54
    new-instance v1, Lcom/yanhua/femv2/utils/ToolsStorage;

    invoke-direct {v1}, Lcom/yanhua/femv2/utils/ToolsStorage;-><init>()V

    sput-object v1, Lcom/yanhua/femv2/utils/ToolsStorage;->classStorageDirectory:Lcom/yanhua/femv2/utils/ToolsStorage;

    :cond_0
    if-eqz p0, :cond_1

    .line 57
    sget-object p0, Lcom/yanhua/femv2/utils/ToolsStorage;->classStorageDirectory:Lcom/yanhua/femv2/utils/ToolsStorage;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->checked:Z

    .line 59
    :cond_1
    sget-object p0, Lcom/yanhua/femv2/utils/ToolsStorage;->classStorageDirectory:Lcom/yanhua/femv2/utils/ToolsStorage;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getSdcRootDir()Ljava/lang/String;
    .locals 2

    .line 120
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    .line 121
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private log(Ljava/lang/String;)V
    .locals 1

    const-string v0, "main"

    .line 265
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public checkStorageDir(J)Z
    .locals 8

    .line 133
    iput-wide p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->minBlockSize:J

    .line 134
    sget-object p1, Lcom/yanhua/femv2/utils/ToolsStorage;->ERROR_NODIRECTORY:Ljava/lang/String;

    iput-object p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->lastErrorString:Ljava/lang/String;

    const/4 p1, 0x1

    .line 135
    iput-boolean p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->checked:Z

    const/4 p2, 0x0

    .line 136
    iput-boolean p2, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z

    .line 138
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 139
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getExternalStorageState:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/yanhua/femv2/utils/ToolsStorage;->log(Ljava/lang/String;)V

    const-string v1, "mounted"

    .line 140
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sdcardDir:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/yanhua/femv2/utils/ToolsStorage;->log(Ljava/lang/String;)V

    .line 143
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->minBlockSize:J

    invoke-direct {p0, v1, v2, v3}, Lcom/yanhua/femv2/utils/ToolsStorage;->checkDir(Ljava/lang/String;J)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 144
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->storageDir:Ljava/lang/String;

    .line 145
    iput-boolean p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z

    .line 146
    sget-object p1, Lcom/yanhua/femv2/utils/ToolsStorage;->ERROR_NONE:Ljava/lang/String;

    iput-object p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->lastErrorString:Ljava/lang/String;

    .line 147
    iget-boolean p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z

    return p1

    :cond_0
    const/4 v0, 0x0

    .line 156
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const-string v2, "mount"

    .line 157
    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v1

    .line 158
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 159
    :try_start_1
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 161
    :try_start_2
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3}, Ljava/lang/String;-><init>()V

    .line 162
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 163
    :cond_1
    :goto_0
    :try_start_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    const-string v5, "secure"

    .line 164
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    const-string v5, "asec"

    .line 166
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_0

    :cond_3
    const-string v5, "fat"

    .line 169
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v6, "*"

    const-string v7, " "

    if-eqz v5, :cond_4

    .line 170
    :try_start_4
    invoke-virtual {v0, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 171
    array-length v5, v0

    if-le v5, p1, :cond_1

    .line 172
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v0, v0, p1

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v3, v0

    goto :goto_0

    :cond_4
    const-string v5, "fuse"

    .line 174
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 175
    invoke-virtual {v0, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 176
    array-length v5, v0

    if-le v5, p1, :cond_1

    .line 177
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v0, v0, p1

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_5
    const-string v0, "\\*"

    .line 182
    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 183
    array-length v3, v0

    if-nez v3, :cond_6

    goto :goto_3

    :cond_6
    const/4 v3, 0x0

    .line 187
    :goto_2
    array-length v5, v0

    if-ge v3, v5, :cond_9

    .line 188
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "check dir:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v0, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/yanhua/femv2/utils/ToolsStorage;->log(Ljava/lang/String;)V

    .line 189
    aget-object v5, v0, v3

    iget-wide v6, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->minBlockSize:J

    invoke-direct {p0, v5, v6, v7}, Lcom/yanhua/femv2/utils/ToolsStorage;->checkDir(Ljava/lang/String;J)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 190
    aget-object v0, v0, v3

    iput-object v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->storageDir:Ljava/lang/String;

    .line 191
    iput-boolean p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z

    goto :goto_4

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 184
    :cond_8
    :goto_3
    sget-object p1, Lcom/yanhua/femv2/utils/ToolsStorage;->ERROR_NODIRECTORY:Ljava/lang/String;

    iput-object p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->lastErrorString:Ljava/lang/String;

    .line 185
    iput-boolean p2, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_9
    :goto_4
    if-eqz v1, :cond_a

    .line 205
    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 208
    :cond_a
    invoke-virtual {v2}, Ljava/io/InputStreamReader;->close()V

    .line 211
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_8

    goto/16 :goto_c

    :catchall_0
    move-exception p1

    goto/16 :goto_d

    :catch_0
    move-exception p1

    goto :goto_5

    :catch_1
    move-exception p1

    goto :goto_6

    :catchall_1
    move-exception p1

    move-object v4, v0

    goto/16 :goto_d

    :catch_2
    move-exception p1

    move-object v4, v0

    goto :goto_5

    :catch_3
    move-exception p1

    move-object v4, v0

    goto :goto_6

    :catchall_2
    move-exception p1

    move-object v2, v0

    goto :goto_7

    :catch_4
    move-exception p1

    move-object v2, v0

    move-object v4, v2

    :goto_5
    move-object v0, v1

    goto :goto_8

    :catch_5
    move-exception p1

    move-object v2, v0

    move-object v4, v2

    :goto_6
    move-object v0, v1

    goto :goto_9

    :catchall_3
    move-exception p1

    move-object v1, v0

    move-object v2, v1

    :goto_7
    move-object v4, v2

    goto :goto_d

    :catch_6
    move-exception p1

    move-object v2, v0

    move-object v4, v2

    .line 200
    :goto_8
    :try_start_6
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 201
    iput-boolean p2, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v0, :cond_b

    .line 205
    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_b
    if-eqz v2, :cond_c

    .line 208
    invoke-virtual {v2}, Ljava/io/InputStreamReader;->close()V

    :cond_c
    if-eqz v4, :cond_f

    .line 211
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_8

    goto :goto_c

    :catch_7
    move-exception p1

    move-object v2, v0

    move-object v4, v2

    .line 197
    :goto_9
    :try_start_8
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 198
    iput-boolean p2, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    if-eqz v0, :cond_d

    .line 205
    :try_start_9
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    goto :goto_a

    :catch_8
    move-exception p1

    goto :goto_b

    :cond_d
    :goto_a
    if-eqz v2, :cond_e

    .line 208
    invoke-virtual {v2}, Ljava/io/InputStreamReader;->close()V

    :cond_e
    if-eqz v4, :cond_f

    .line 211
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_8

    goto :goto_c

    .line 214
    :goto_b
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 218
    :cond_f
    :goto_c
    iget-boolean p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z

    return p1

    :catchall_4
    move-exception p1

    move-object v1, v0

    :goto_d
    if-eqz v1, :cond_10

    .line 205
    :try_start_a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_e

    :catch_9
    move-exception p2

    goto :goto_f

    :cond_10
    :goto_e
    if-eqz v2, :cond_11

    .line 208
    invoke-virtual {v2}, Ljava/io/InputStreamReader;->close()V

    :cond_11
    if-eqz v4, :cond_12

    .line 211
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_9

    goto :goto_10

    .line 214
    :goto_f
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 216
    :cond_12
    :goto_10
    throw p1
.end method

.method public declared-synchronized getAvailableMemorySize()J
    .locals 2

    monitor-enter p0

    .line 92
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    iget-object v1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->storageDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 93
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v1

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    mul-int v1, v1, v0

    int-to-long v0, v1

    .line 94
    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getLastErrorString()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 103
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->lastErrorString:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getStorageDir()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->storageDir:Ljava/lang/String;

    return-object v0
.end method

.method public declared-synchronized getYanhuaAvailableDir()Ljava/lang/String;
    .locals 2

    monitor-enter p0

    .line 68
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->storageDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "yanhua_acdp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized hasAvailableDirectory()Z
    .locals 2

    monitor-enter p0

    .line 113
    :try_start_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->checked:Z

    if-nez v0, :cond_0

    .line 114
    iget-wide v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->minBlockSize:J

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/utils/ToolsStorage;->checkStorageDir(J)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z

    .line 116
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->hasStorageDir:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setMinBlockSize(J)V
    .locals 0

    monitor-enter p0

    .line 81
    :try_start_0
    iput-wide p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->minBlockSize:J

    const/4 p1, 0x0

    .line 82
    iput-boolean p1, p0, Lcom/yanhua/femv2/utils/ToolsStorage;->checked:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
