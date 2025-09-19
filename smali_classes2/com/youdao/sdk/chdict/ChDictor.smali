.class public Lcom/youdao/sdk/chdict/ChDictor;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static OfflineDictStorePosition:Ljava/lang/String;

.field private static backUpFolder:Ljava/io/File;

.field private static backUpFolderPath:Ljava/lang/String;


# instance fields
.field private context:Landroid/content/Context;

.field private defaultPath:Ljava/lang/String;

.field private updateDict:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 48
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/yuwen/backup/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/chdict/ChDictor;->defaultPath:Ljava/lang/String;

    .line 58
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {v0, v2}, Lcom/youdao/sdk/common/AndroidUtils;->isPermissionGranted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "Init failed, storage permission request."

    .line 59
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 63
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iput-object p2, p0, Lcom/youdao/sdk/chdict/ChDictor;->context:Landroid/content/Context;

    .line 64
    sput-object p1, Lcom/youdao/sdk/chdict/ChDictor;->backUpFolderPath:Ljava/lang/String;

    return-void

    .line 67
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 68
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object p2, Lcom/youdao/sdk/chdict/ChDictor;->backUpFolder:Ljava/io/File;

    goto :goto_0

    .line 70
    :cond_2
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/youdao/sdk/chdict/ChDictor;->defaultPath:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object p1, Lcom/youdao/sdk/chdict/ChDictor;->backUpFolder:Ljava/io/File;

    .line 71
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 73
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "The dictFilePath is null and Default path used:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ChDictor"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private createTmp(Ljava/io/InputStream;)Ljava/io/File;
    .locals 5

    .line 146
    :try_start_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/youdao/sdk/chdict/ChDictor;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/hh"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 147
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 148
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 151
    :cond_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v2, 0x400

    new-array v2, v2, [B

    .line 154
    :goto_0
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    const/4 v4, 0x0

    .line 156
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 158
    :cond_1
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V

    .line 159
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 160
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 163
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public init()V
    .locals 11

    .line 94
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    .line 96
    invoke-static {}, Lcom/youdao/sdk/chdict/other/i;->values()[Lcom/youdao/sdk/chdict/other/i;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_5

    aget-object v6, v2, v5

    .line 99
    iget-object v7, p0, Lcom/youdao/sdk/chdict/ChDictor;->context:Landroid/content/Context;

    const-string v8, "/"

    if-eqz v7, :cond_1

    .line 100
    new-instance v7, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/youdao/sdk/chdict/ChDictor;->context:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/youdao/sdk/chdict/other/i;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 103
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_0

    iget-boolean v9, p0, Lcom/youdao/sdk/chdict/ChDictor;->updateDict:Z

    if-eqz v9, :cond_2

    .line 104
    :cond_0
    iget-object v7, p0, Lcom/youdao/sdk/chdict/ChDictor;->context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v10, Lcom/youdao/sdk/chdict/ChDictor;->backUpFolderPath:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/youdao/sdk/chdict/other/i;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    .line 105
    invoke-direct {p0, v6}, Lcom/youdao/sdk/chdict/ChDictor;->createTmp(Ljava/io/InputStream;)Ljava/io/File;

    move-result-object v7

    .line 106
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    goto :goto_1

    .line 108
    :cond_1
    new-instance v7, Ljava/io/File;

    sget-object v9, Lcom/youdao/sdk/chdict/ChDictor;->backUpFolder:Ljava/io/File;

    invoke-virtual {v6}, Lcom/youdao/sdk/chdict/other/i;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v9, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 110
    :cond_2
    :goto_1
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 111
    iget-object v2, p0, Lcom/youdao/sdk/chdict/ChDictor;->context:Landroid/content/Context;

    if-nez v2, :cond_3

    .line 112
    sget-object v2, Lcom/youdao/sdk/chdict/ChDictor;->backUpFolder:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/youdao/sdk/chdict/ChDictor;->OfflineDictStorePosition:Ljava/lang/String;

    goto :goto_2

    .line 114
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/youdao/sdk/chdict/ChDictor;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/youdao/sdk/chdict/ChDictor;->OfflineDictStorePosition:Ljava/lang/String;

    goto :goto_2

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 121
    :cond_5
    :goto_2
    invoke-static {}, Lcom/youdao/sdk/chdict/other/i;->values()[Lcom/youdao/sdk/chdict/other/i;

    move-result-object v2

    array-length v3, v2

    :goto_3
    if-ge v4, v3, :cond_7

    aget-object v5, v2, v4

    .line 122
    new-instance v6, Ljava/io/File;

    sget-object v7, Lcom/youdao/sdk/chdict/ChDictor;->OfflineDictStorePosition:Ljava/lang/String;

    .line 123
    invoke-virtual {v5}, Lcom/youdao/sdk/chdict/other/i;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v6, v5, Lcom/youdao/sdk/chdict/other/i;->dbFile:Ljava/io/File;

    .line 124
    iget-object v6, v5, Lcom/youdao/sdk/chdict/other/i;->dbFile:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 127
    :try_start_0
    iget-object v6, v5, Lcom/youdao/sdk/chdict/other/i;->dbFile:Ljava/io/File;

    .line 128
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const v8, 0x10000011

    .line 127
    invoke-static {v6, v7, v8}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v6

    iput-object v6, v5, Lcom/youdao/sdk/chdict/other/i;->db:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v6, 0x1

    .line 132
    iput-boolean v6, v5, Lcom/youdao/sdk/chdict/other/i;->isAvailable:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v5

    .line 134
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    :cond_6
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 139
    :cond_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Datar init time: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "k12test"

    .line 139
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public declared-synchronized lookup(Ljava/lang/String;Lcom/youdao/sdk/chdict/DictListener;)V
    .locals 0

    monitor-enter p0

    .line 86
    :try_start_0
    invoke-static {p1, p2}, Lcom/youdao/sdk/chdict/other/b;->a(Ljava/lang/String;Lcom/youdao/sdk/chdict/DictListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setUpdateDict(Z)V
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/youdao/sdk/chdict/ChDictor;->updateDict:Z

    return-void
.end method
