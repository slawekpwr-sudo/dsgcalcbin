.class public Lcom/mob/tools/a/k;
.super Ljava/lang/Object;


# static fields
.field private static a:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;Ljava/io/File;Ljava/io/File;Landroid/os/HandlerThread;)I
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 290
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object v6

    const-string v0, "025bc5babhcbbgbadbcbdfdbchRdIbhbbbg7adBeh\'bcbMcc[dNbh"

    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const-string v0, "010=cc]dg8chWdFbhbbbg=ad"

    .line 291
    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-array v10, v4, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v10, v5

    new-array v11, v4, [Ljava/lang/Object;

    aput-object p1, v11, v5

    .line 290
    invoke-virtual/range {v6 .. v11}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 292
    invoke-static/range {p0 .. p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object v6

    const-string v7, "024bc^babhcbbgbadbcbdfdbch0fdee\'ef8bee_dcHba9bj"

    invoke-static {v7}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 293
    new-instance v7, Ljava/io/FileOutputStream;

    move-object/from16 v8, p3

    invoke-direct {v7, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 294
    :try_start_1
    new-instance v8, Ljava/io/FileOutputStream;

    move-object/from16 v9, p4

    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 295
    :try_start_2
    new-instance v9, Ljava/io/FileOutputStream;

    move-object/from16 v10, p5

    invoke-direct {v9, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 296
    :try_start_3
    invoke-static/range {p0 .. p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object v1

    const-class v10, Landroid/os/IBinder;

    const-string v11, "012BdfSfdeeLefcbbdbd0bc:ba"

    invoke-static {v11}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x6

    new-array v13, v12, [Ljava/lang/Class;

    const-class v14, Ljava/io/FileDescriptor;

    aput-object v14, v13, v5

    const-class v14, Ljava/io/FileDescriptor;

    aput-object v14, v13, v4

    const-class v14, Ljava/io/FileDescriptor;

    aput-object v14, v13, v2

    const-class v14, [Ljava/lang/String;

    aput-object v14, v13, v3

    const-string v14, "024bcWbabhcbbgbadbcbdfdbchMfdee5ef_bee2dc?baZbj"

    .line 298
    invoke-static {v14}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v14

    const/4 v15, 0x4

    aput-object v14, v13, v15

    const-class v14, Landroid/os/ResultReceiver;

    const/16 v16, 0x5

    aput-object v14, v13, v16

    new-array v12, v12, [Ljava/lang/Object;

    .line 299
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v14

    aput-object v14, v12, v5

    invoke-virtual {v8}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v14

    aput-object v14, v12, v4

    invoke-virtual {v9}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v14

    aput-object v14, v12, v2

    aput-object p2, v12, v3

    aput-object v6, v12, v15

    new-instance v6, Landroid/os/ResultReceiver;

    new-instance v14, Landroid/os/Handler;

    .line 300
    invoke-virtual/range {p6 .. p6}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v15

    invoke-direct {v14, v15}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v6, v14}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    aput-object v6, v12, v16

    move-object/from16 p0, v1

    move-object/from16 p1, v10

    move-object/from16 p2, v0

    move-object/from16 p3, v11

    move-object/from16 p4, v13

    move-object/from16 p5, v12

    .line 296
    invoke-virtual/range {p0 .. p5}, Lcom/mob/tools/a/h;->a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    new-array v0, v3, [Ljava/io/Closeable;

    aput-object v7, v0, v5

    aput-object v8, v0, v4

    aput-object v9, v0, v2

    .line 303
    invoke-static {v0}, Lcom/mob/tools/utils/FileUtils;->closeIO([Ljava/io/Closeable;)V

    return v5

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v9, v1

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v8, v1

    goto :goto_0

    :catchall_3
    move-exception v0

    move-object v7, v1

    move-object v8, v7

    :goto_0
    move-object v9, v8

    :goto_1
    new-array v1, v3, [Ljava/io/Closeable;

    aput-object v7, v1, v5

    aput-object v8, v1, v4

    aput-object v9, v1, v2

    invoke-static {v1}, Lcom/mob/tools/utils/FileUtils;->closeIO([Ljava/io/Closeable;)V

    .line 304
    throw v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 309
    invoke-static {p0}, Lcom/mob/tools/a/k;->c(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x0

    .line 310
    invoke-static {p0, p1, p2, v1, v0}, Lcom/mob/tools/a/k;->a(Landroid/content/Context;Ljava/lang/String;III)Landroid/content/pm/PackageInfo;

    move-result-object p0

    return-object p0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;III)Landroid/content/pm/PackageInfo;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 314
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 317
    :cond_0
    invoke-static {p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object v0

    const-string p0, "025bc_babhcbbgbadbcbdfdbch4dEbhbbbg5ad:eh9bcb%cc;d7bh"

    invoke-static {p0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string p0, "010(ccYdg5ch2d]bhbbbgYad"

    .line 318
    invoke-static {p0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 p0, 0x1

    new-array v4, p0, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    new-array v5, p0, [Ljava/lang/Object;

    const-string p0, "007hbaWbj8b[cc*d"

    invoke-static {p0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v5, v6

    .line 317
    invoke-virtual/range {v0 .. v5}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    .line 319
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 320
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_0
    const-string v2, "034bcGbabhcbbgbadb(aYcbVcgdcgRdb;hPbddbcgeg+baPbj!bRccDdCehNbcbCcc2d-bh"

    .line 322
    invoke-static {v2}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 323
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 324
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 325
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 326
    invoke-interface {p0, p4, v0, v1, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 327
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 328
    sget-object p0, Landroid/content/pm/PackageInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/PackageInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 330
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 331
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 330
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 331
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 332
    throw p0
.end method

.method public static a(Landroid/content/Context;ZZZ)Ljava/util/ArrayList;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "ZZZ)",
            "Ljava/util/ArrayList<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 72
    :try_start_0
    invoke-static {p0}, Lcom/mob/tools/a/k;->a(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    .line 73
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    if-eqz p3, :cond_0

    .line 77
    invoke-static {p0}, Lcom/mob/tools/a/k;->b(Landroid/content/Context;)Ljava/util/HashMap;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    if-eqz v0, :cond_a

    .line 79
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    .line 80
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 81
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 84
    :try_start_1
    invoke-static {p0, v7, v5}, Lcom/mob/tools/a/k;->a(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v7

    .line 86
    :try_start_2
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v8

    invoke-virtual {v8, v7}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    move-object v7, v2

    :goto_2
    if-eqz v7, :cond_9

    if-eqz p1, :cond_2

    .line 90
    invoke-static {v7}, Lcom/mob/tools/a/k;->a(Landroid/content/pm/PackageInfo;)Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_1

    :cond_2
    if-nez p2, :cond_3

    .line 94
    invoke-static {v7}, Lcom/mob/tools/a/k;->a(Landroid/content/pm/PackageInfo;)Z

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_1

    .line 98
    :cond_3
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    const-string v9, "003h<bjcc"

    .line 99
    invoke-static {v9}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_7

    if-eqz v3, :cond_4

    .line 104
    iget-object v9, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-static {v9}, Lcom/mob/tools/utils/Data;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    goto :goto_3

    .line 106
    :cond_4
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    move-object v9, v2

    .line 108
    :goto_3
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz v10, :cond_6

    .line 116
    :try_start_3
    iget-object v6, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v6, v4}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    .line 119
    :catchall_1
    :try_start_4
    iget-object v6, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iget-object v9, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v9, v9, Landroid/content/pm/ApplicationInfo;->labelRes:I

    iget-object v10, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v4, v6, v9, v10}, Landroid/content/pm/PackageManager;->getText(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_4

    :catchall_2
    move-object v6, v2

    :goto_4
    if-nez v6, :cond_5

    .line 122
    :try_start_5
    iget-object v6, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    goto :goto_5

    :cond_5
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_5
    move-object v9, v6

    .line 123
    iget-object v6, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-static {v6}, Lcom/mob/tools/utils/Data;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v6, 0x1

    :cond_6
    const-string v10, "004cb(bdKd"

    .line 126
    invoke-static {v10}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    const-string v9, "007_bbId=bhdfbgcbFc"

    .line 128
    invoke-static {v9}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v7, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v9, "006dcb^dcYed"

    .line 129
    invoke-static {v9}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-boolean v10, v10, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v10, :cond_8

    const-string v10, "1"

    goto :goto_6

    :cond_8
    const-string v10, "0"

    :goto_6
    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v9, "016+cdbgbhdf9g_cgOc?df3gbeeKcibgbd*d"

    .line 130
    invoke-static {v9}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-wide v10, v7, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    invoke-static {v10, v11}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v9, "014eb=df-g ceIhLbaGbgdTcibgbdUd"

    .line 131
    invoke-static {v9}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-wide v10, v7, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-static {v10, v11}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v9, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    if-eqz p3, :cond_1

    if-eqz v6, :cond_1

    .line 135
    invoke-static {p0, v3}, Lcom/mob/tools/a/k;->a(Landroid/content/Context;Ljava/util/HashMap;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto/16 :goto_1

    :cond_a
    return-object v1

    :catchall_3
    move-exception p0

    .line 141
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I

    .line 142
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static a(Landroid/content/Context;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 41
    new-instance v0, Landroid/os/HandlerThread;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/mob/commons/w;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "XPL-1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 42
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    const/16 v1, 0x12

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "0058bdWd%bgebbe"

    .line 45
    invoke-static {v3}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v4

    invoke-interface {v4}, Lcom/mob/tools/a/a;->z()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {}, Lcom/mob/tools/a/k;->a()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 47
    invoke-static {p0, v0}, Lcom/mob/tools/a/k;->a(Landroid/content/Context;Landroid/os/HandlerThread;)Ljava/util/Set;

    move-result-object v2

    :cond_0
    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 49
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v4

    if-ne v4, v3, :cond_2

    invoke-static {p0}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v4

    invoke-interface {v4}, Lcom/mob/tools/a/a;->aE()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 51
    :cond_1
    invoke-static {p0, v3, v0}, Lcom/mob/tools/a/k;->a(Landroid/content/Context;ZLandroid/os/HandlerThread;)Ljava/util/Set;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 57
    :cond_2
    :try_start_1
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p0, v1, :cond_3

    .line 58
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    goto :goto_0

    .line 60
    :cond_3
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 63
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 54
    :try_start_2
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v3

    invoke-virtual {v3, p0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 57
    :try_start_3
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p0, v1, :cond_4

    .line 58
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    goto :goto_0

    .line 60
    :cond_4
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    return-object v2

    :catchall_2
    move-exception p0

    .line 57
    :try_start_4
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v1, :cond_5

    .line 58
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    goto :goto_1

    .line 60
    :cond_5
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    .line 63
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 65
    :goto_1
    throw p0
.end method

.method public static a(Landroid/content/Context;Landroid/os/HandlerThread;)Ljava/util/Set;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/os/HandlerThread;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 179
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, ".tmp11"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 180
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 181
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 183
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "002JbgYc"

    invoke-static {v3}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 184
    new-instance v9, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "out"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 185
    new-instance v10, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "err"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v10, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 186
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 187
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    :cond_1
    const/4 v11, 0x3

    const/4 v12, 0x2

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    :try_start_0
    const-string v0, "007hbaPbj]bKccHd"

    .line 194
    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v4, v12, [Ljava/lang/String;

    const-string v0, "004eKbgdfYg"

    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v15

    const-string v0, "packages"

    aput-object v0, v4, v13

    move-object/from16 v2, p0

    move-object v5, v1

    move-object v6, v9

    move-object v7, v10

    move-object/from16 v8, p1

    invoke-static/range {v2 .. v8}, Lcom/mob/tools/a/k;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;Ljava/io/File;Ljava/io/File;Landroid/os/HandlerThread;)I

    .line 195
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_4

    .line 196
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 197
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 198
    :try_start_1
    new-instance v3, Ljava/io/InputStreamReader;

    const-string/jumbo v4, "utf-8"

    invoke-direct {v3, v2, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 199
    :try_start_2
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 200
    :try_start_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    const-string v6, "008hba-bjQb,cc]di"

    .line 201
    invoke-static {v6}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_0
    if-eqz v5, :cond_3

    .line 203
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 204
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-le v7, v8, :cond_2

    .line 205
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v5, v15, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 206
    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 207
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 208
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 209
    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 213
    :cond_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :cond_3
    new-array v5, v11, [Ljava/io/Closeable;

    aput-object v4, v5, v15

    aput-object v3, v5, v13

    aput-object v2, v5, v12

    .line 218
    invoke-static {v5}, Lcom/mob/commons/s;->a([Ljava/io/Closeable;)V

    .line 219
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 220
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 221
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    return-object v0

    :catchall_0
    move-exception v0

    move-object v14, v4

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v3, v14

    goto :goto_1

    :cond_4
    new-array v0, v11, [Ljava/io/Closeable;

    aput-object v14, v0, v15

    aput-object v14, v0, v13

    aput-object v14, v0, v12

    .line 218
    invoke-static {v0}, Lcom/mob/commons/s;->a([Ljava/io/Closeable;)V

    .line 219
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 220
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 221
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    return-object v14

    :catchall_3
    move-exception v0

    move-object v2, v14

    move-object v3, v2

    :goto_1
    new-array v4, v11, [Ljava/io/Closeable;

    aput-object v14, v4, v15

    aput-object v3, v4, v13

    aput-object v2, v4, v12

    .line 218
    invoke-static {v4}, Lcom/mob/commons/s;->a([Ljava/io/Closeable;)V

    .line 219
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 220
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 221
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    .line 222
    throw v0
.end method

.method public static a(Landroid/content/Context;ZLandroid/os/HandlerThread;)Ljava/util/Set;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Z",
            "Landroid/os/HandlerThread;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 227
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, ".tmp11"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 228
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 229
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 231
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "002ZbgUc"

    invoke-static {v3}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 232
    new-instance v9, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "out"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 233
    new-instance v10, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "err"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v10, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 234
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 235
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    :cond_1
    const-string v0, "0"

    const/4 v2, 0x4

    const-string v3, "--user"

    const-string v4, "-a"

    const/4 v5, 0x5

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x1

    const/4 v14, 0x3

    const/4 v15, 0x0

    if-eqz p1, :cond_2

    :try_start_0
    const-string v6, "007hba3bj7b<cc=d"

    .line 243
    invoke-static {v6}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v5, v5, [Ljava/lang/String;

    const-string v7, "016Rbcbe>dFbhbifgCbag!bgbbbg.gXbg[dXdf"

    invoke-static {v7}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v15

    aput-object v4, v5, v13

    const-string v4, "026bc!babhcbbgbadbbgCcgdcgFdbZbag-bgcb[cKdbehcjcgcf"

    .line 244
    invoke-static {v4}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v5, v12

    aput-object v3, v5, v14

    aput-object v0, v5, v2

    move-object/from16 v2, p0

    move-object v3, v6

    move-object v4, v5

    move-object v5, v1

    move-object v6, v9

    move-object v7, v10

    move-object/from16 v8, p2

    .line 243
    invoke-static/range {v2 .. v8}, Lcom/mob/tools/a/k;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;Ljava/io/File;Ljava/io/File;Landroid/os/HandlerThread;)I

    goto :goto_0

    :cond_2
    const-string v6, "007hbaNbjJb@ccUd"

    .line 248
    invoke-static {v6}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x7

    new-array v7, v7, [Ljava/lang/String;

    const-string v8, "0165bcbeQdRbhbifg\'bagUbgbbbgOg$bgFd%df"

    invoke-static {v8}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v15

    aput-object v4, v7, v13

    const-string v4, "026bcTbabhcbbgbadbbg)cgdcg(db*bagKbgcbWc_dbehcjcgcf"

    .line 249
    invoke-static {v4}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v7, v12

    const-string v4, "-c"

    aput-object v4, v7, v14

    const-string v4, "032bcPbabhcbbgbadbbg2cgdcg=dbQabgd;cccbbhbidbdacjcecfefdheced"

    .line 250
    invoke-static {v4}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v7, v2

    aput-object v3, v7, v5

    const/4 v2, 0x6

    aput-object v0, v7, v2

    move-object/from16 v2, p0

    move-object v3, v6

    move-object v4, v7

    move-object v5, v1

    move-object v6, v9

    move-object v7, v10

    move-object/from16 v8, p2

    .line 248
    invoke-static/range {v2 .. v8}, Lcom/mob/tools/a/k;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;Ljava/io/File;Ljava/io/File;Landroid/os/HandlerThread;)I

    .line 253
    :goto_0
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_5

    .line 254
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 255
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 256
    :try_start_1
    new-instance v3, Ljava/io/InputStreamReader;

    const-string/jumbo v4, "utf-8"

    invoke-direct {v3, v2, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 257
    :try_start_2
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 258
    :try_start_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    const-string v6, "012hbaYbjYb:ccUd)cfLb5bd4d>ge"

    .line 259
    invoke-static {v6}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_1
    if-eqz v5, :cond_4

    .line 261
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 262
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-le v7, v8, :cond_3

    .line 263
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v5, v15, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 264
    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 265
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 266
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 267
    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 271
    :cond_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :cond_4
    new-array v5, v14, [Ljava/io/Closeable;

    aput-object v4, v5, v15

    aput-object v3, v5, v13

    aput-object v2, v5, v12

    .line 276
    invoke-static {v5}, Lcom/mob/tools/utils/FileUtils;->closeIO([Ljava/io/Closeable;)V

    .line 277
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 278
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 279
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    return-object v0

    :catchall_0
    move-exception v0

    move-object v11, v4

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v3, v11

    goto :goto_2

    :cond_5
    new-array v0, v14, [Ljava/io/Closeable;

    aput-object v11, v0, v15

    aput-object v11, v0, v13

    aput-object v11, v0, v12

    .line 276
    invoke-static {v0}, Lcom/mob/tools/utils/FileUtils;->closeIO([Ljava/io/Closeable;)V

    .line 277
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 278
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 279
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    return-object v11

    :catchall_3
    move-exception v0

    move-object v2, v11

    move-object v3, v2

    :goto_2
    new-array v4, v14, [Ljava/io/Closeable;

    aput-object v11, v4, v15

    aput-object v3, v4, v13

    aput-object v2, v4, v12

    .line 276
    invoke-static {v4}, Lcom/mob/tools/utils/FileUtils;->closeIO([Ljava/io/Closeable;)V

    .line 277
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 278
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 279
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    .line 280
    throw v0
.end method

.method private static a(Landroid/content/Context;Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    :try_start_0
    const-string v0, "005JdbIbc+dfca"

    .line 165
    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mob/tools/utils/ResHelper;->getDataCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/mob/tools/utils/ResHelper;->saveObjectToFile(Ljava/lang/String;Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 168
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public static a()Z
    .locals 6

    const/4 v0, 0x1

    .line 350
    :try_start_0
    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getManufacturer()Ljava/lang/String;

    move-result-object v1

    const-string v2, "006fZbeCbPdd:dZbg"

    .line 351
    invoke-static {v2}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 352
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-array v3, v0, [I

    .line 354
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mob/tools/utils/DH$RequestBuilder;->getHmOsDetailedVer()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v4

    new-instance v5, Lcom/mob/tools/a/k$1;

    invoke-direct {v5, v3, v1}, Lcom/mob/tools/a/k$1;-><init>([ILjava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v4, v5}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V

    .line 370
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->await()V

    .line 372
    aget v1, v3, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gtz v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 377
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return v0
.end method

.method private static a(Landroid/content/pm/PackageInfo;)Z
    .locals 3

    .line 173
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 174
    :goto_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 p0, p0, 0x80

    if-ne p0, v1, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    if-nez v0, :cond_3

    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_2
    return v1
.end method

.method private static b(Landroid/content/Context;)Ljava/util/HashMap;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    :try_start_0
    const-string v0, "005IdbLbc+dfca"

    .line 149
    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mob/tools/utils/ResHelper;->getDataCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/utils/ResHelper;->readObjectFromFile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 153
    :try_start_1
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I

    const-string v0, "005;dbHbc2dfca"

    .line 154
    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mob/tools/utils/ResHelper;->getDataCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 156
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I

    :goto_0
    const/4 v0, 0x0

    :goto_1
    return-object v0
.end method

.method private static c(Landroid/content/Context;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 336
    sget v0, Lcom/mob/tools/a/k;->a:I

    if-eqz v0, :cond_0

    return v0

    :cond_0
    const-string v0, "034bcPbabhcbbgbadbFaEcbLcgdcg5db$h@bddbcgeg]ba;bj3b@ccBd[eh9bcbPccTd?bh"

    .line 339
    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "004LchAg=bedc"

    .line 340
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 341
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "$"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 342
    invoke-static {p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object p0

    const-string v1, "026;ciedcjcfchcjefcicgeacfbfccDdg2eg7ba9bjDbNcc3d[cg@c[cdcb"

    .line 343
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 342
    invoke-virtual {p0, v0, v1, v2}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    sput p0, Lcom/mob/tools/a/k;->a:I

    .line 344
    sget p0, Lcom/mob/tools/a/k;->a:I

    return p0
.end method
