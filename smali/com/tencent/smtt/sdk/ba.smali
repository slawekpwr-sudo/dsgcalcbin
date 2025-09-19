.class Lcom/tencent/smtt/sdk/ba;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/content/Context;

.field private c:Ljava/lang/String;

.field private d:[Ljava/lang/String;

.field private e:Lcom/tencent/smtt/export/external/DexLoader;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/tencent/smtt/sdk/ba;->a:Landroid/content/Context;

    iput-object v0, p0, Lcom/tencent/smtt/sdk/ba;->b:Landroid/content/Context;

    iput-object v0, p0, Lcom/tencent/smtt/sdk/ba;->c:Ljava/lang/String;

    iput-object v0, p0, Lcom/tencent/smtt/sdk/ba;->d:[Ljava/lang/String;

    iput-object v0, p0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    const-string v1, "TbsDexOpt"

    iput-object v1, p0, Lcom/tencent/smtt/sdk/ba;->f:Ljava/lang/String;

    iput-object v0, p0, Lcom/tencent/smtt/sdk/ba;->g:Ljava/lang/String;

    const-string v0, "TbsWizard"

    const-string v1, "construction start..."

    invoke-static {v0, v1}, Lcom/tencent/smtt/utils/TbsLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_4

    if-nez p2, :cond_0

    invoke-static {}, Lcom/tencent/smtt/sdk/TbsShareManager;->getHostCorePathAppDefined()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    :cond_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    if-eqz p5, :cond_4

    array-length v1, p5

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/tencent/smtt/sdk/ba;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/tencent/smtt/sdk/ba;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/tencent/smtt/sdk/ba;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/tencent/smtt/sdk/ba;->d:[Ljava/lang/String;

    iput-object p4, p0, Lcom/tencent/smtt/sdk/ba;->f:Ljava/lang/String;

    new-instance p3, Lcom/tencent/smtt/export/external/DexLoader;

    iget-object v4, p0, Lcom/tencent/smtt/sdk/ba;->a:Landroid/content/Context;

    iget-object v5, p0, Lcom/tencent/smtt/sdk/ba;->d:[Ljava/lang/String;

    sget-object v7, Lcom/tencent/smtt/sdk/QbSdk;->l:Ljava/util/Map;

    move-object v2, p3

    move-object v3, p6

    move-object v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/tencent/smtt/export/external/DexLoader;-><init>(Ljava/lang/String;Landroid/content/Context;[Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    iput-object p3, p0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    iget-object p3, p0, Lcom/tencent/smtt/sdk/ba;->c:Ljava/lang/String;

    invoke-static {p2, p3}, Lcom/tencent/smtt/export/external/libwebp;->loadWepLibraryIfNeed(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/tencent/smtt/sdk/ba;->a:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    iget-object p2, p2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const-string p3, "com.nd.android.pandahome2"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 p3, 0x0

    const/4 p4, 0x1

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    new-array p5, p4, [Ljava/lang/Class;

    const-class p6, Landroid/content/Context;

    aput-object p6, p5, p3

    new-array p6, p4, [Ljava/lang/Object;

    iget-object v1, p0, Lcom/tencent/smtt/sdk/ba;->a:Landroid/content/Context;

    aput-object v1, p6, p3

    const-string v1, "com.tencent.tbs.common.beacon.X5CoreBeaconUploader"

    const-string v2, "getInstance"

    invoke-virtual {p2, v1, v2, p5, p6}, Lcom/tencent/smtt/export/external/DexLoader;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    sget-object p2, Lcom/tencent/smtt/sdk/QbSdk;->l:Ljava/util/Map;

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    new-array p5, p4, [Ljava/lang/Class;

    const-class p6, Ljava/util/Map;

    aput-object p6, p5, p3

    new-array p4, p4, [Ljava/lang/Object;

    sget-object p6, Lcom/tencent/smtt/sdk/QbSdk;->l:Ljava/util/Map;

    aput-object p6, p4, p3

    const-string p3, "com.tencent.tbs.tbsshell.TBSShell"

    const-string p6, "initTbsSettings"

    invoke-virtual {p2, p3, p6, p5, p4}, Lcom/tencent/smtt/export/external/DexLoader;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-direct {p0, p1}, Lcom/tencent/smtt/sdk/ba;->a(Landroid/content/Context;)I

    move-result p1

    if-ltz p1, :cond_3

    const-string p1, "construction end..."

    invoke-static {v0, p1}, Lcom/tencent/smtt/utils/TbsLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    new-instance p2, Ljava/lang/Exception;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "TbsWizard init error: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; msg: "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/tencent/smtt/sdk/ba;->g:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_4
    new-instance p4, Ljava/lang/Exception;

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "TbsWizard paramter error:-1callerContext:"

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "hostcontext"

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "isEmpty"

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, "dexfileList"

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p4
.end method

.method private a(Landroid/content/Context;)I
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/tencent/smtt/sdk/ba;->b:Landroid/content/Context;

    const v2, 0xa9ec

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "3.3.0.1004"

    const-string v4, "initTesRuntimeEnvironment"

    const/4 v5, 0x7

    const/4 v6, 0x6

    const-string v8, "com.tencent.tbs.tbsshell.TBSShell"

    const/4 v9, 0x5

    const/4 v10, 0x4

    const/4 v11, 0x3

    const/4 v12, 0x2

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-nez v1, :cond_0

    invoke-static {}, Lcom/tencent/smtt/sdk/TbsShareManager;->getHostCorePathAppDefined()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    const/16 v15, 0x9

    new-array v7, v15, [Ljava/lang/Class;

    const-class v17, Landroid/content/Context;

    aput-object v17, v7, v14

    const-class v17, Landroid/content/Context;

    aput-object v17, v7, v13

    const-class v17, Lcom/tencent/smtt/export/external/DexLoader;

    aput-object v17, v7, v12

    const-class v17, Ljava/lang/String;

    aput-object v17, v7, v11

    const-class v17, Ljava/lang/String;

    aput-object v17, v7, v10

    const-class v17, Ljava/lang/String;

    aput-object v17, v7, v9

    sget-object v17, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v17, v7, v6

    const-class v17, Ljava/lang/String;

    aput-object v17, v7, v5

    const-class v17, Ljava/lang/String;

    const/16 v16, 0x8

    aput-object v17, v7, v16

    new-array v15, v15, [Ljava/lang/Object;

    aput-object p1, v15, v14

    iget-object v14, v0, Lcom/tencent/smtt/sdk/ba;->b:Landroid/content/Context;

    aput-object v14, v15, v13

    iget-object v14, v0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    aput-object v14, v15, v12

    iget-object v14, v0, Lcom/tencent/smtt/sdk/ba;->c:Ljava/lang/String;

    aput-object v14, v15, v11

    iget-object v14, v0, Lcom/tencent/smtt/sdk/ba;->f:Ljava/lang/String;

    aput-object v14, v15, v10

    aput-object v3, v15, v9

    aput-object v2, v15, v6

    invoke-static {}, Lcom/tencent/smtt/sdk/QbSdk;->a()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v15, v5

    invoke-static {}, Lcom/tencent/smtt/sdk/TbsShareManager;->getHostCorePathAppDefined()Ljava/lang/String;

    move-result-object v2

    const/16 v14, 0x8

    aput-object v2, v15, v14

    invoke-virtual {v1, v8, v4, v7, v15}, Lcom/tencent/smtt/export/external/DexLoader;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/16 v14, 0x8

    iget-object v1, v0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    new-array v7, v14, [Ljava/lang/Class;

    const-class v14, Landroid/content/Context;

    const/4 v15, 0x0

    aput-object v14, v7, v15

    const-class v14, Landroid/content/Context;

    aput-object v14, v7, v13

    const-class v14, Lcom/tencent/smtt/export/external/DexLoader;

    aput-object v14, v7, v12

    const-class v14, Ljava/lang/String;

    aput-object v14, v7, v11

    const-class v14, Ljava/lang/String;

    aput-object v14, v7, v10

    const-class v14, Ljava/lang/String;

    aput-object v14, v7, v9

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v14, v7, v6

    const-class v14, Ljava/lang/String;

    aput-object v14, v7, v5

    const/16 v14, 0x8

    new-array v14, v14, [Ljava/lang/Object;

    const/4 v15, 0x0

    aput-object p1, v14, v15

    iget-object v15, v0, Lcom/tencent/smtt/sdk/ba;->b:Landroid/content/Context;

    aput-object v15, v14, v13

    iget-object v15, v0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    aput-object v15, v14, v12

    iget-object v15, v0, Lcom/tencent/smtt/sdk/ba;->c:Ljava/lang/String;

    aput-object v15, v14, v11

    iget-object v15, v0, Lcom/tencent/smtt/sdk/ba;->f:Ljava/lang/String;

    aput-object v15, v14, v10

    aput-object v3, v14, v9

    aput-object v2, v14, v6

    invoke-static {}, Lcom/tencent/smtt/sdk/QbSdk;->a()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v14, v5

    invoke-virtual {v1, v8, v4, v7, v14}, Lcom/tencent/smtt/export/external/DexLoader;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/tencent/smtt/sdk/ba;->c()V

    invoke-direct/range {p0 .. p0}, Lcom/tencent/smtt/sdk/ba;->d()V

    iget-object v1, v0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    new-array v2, v9, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v3, v2, v5

    const-class v3, Landroid/content/Context;

    aput-object v3, v2, v13

    const-class v3, Lcom/tencent/smtt/export/external/DexLoader;

    aput-object v3, v2, v12

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v11

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v10

    new-array v3, v9, [Ljava/lang/Object;

    aput-object p1, v3, v5

    iget-object v5, v0, Lcom/tencent/smtt/sdk/ba;->b:Landroid/content/Context;

    aput-object v5, v3, v13

    aput-object v1, v3, v12

    iget-object v5, v0, Lcom/tencent/smtt/sdk/ba;->c:Ljava/lang/String;

    aput-object v5, v3, v11

    iget-object v5, v0, Lcom/tencent/smtt/sdk/ba;->f:Ljava/lang/String;

    aput-object v5, v3, v10

    invoke-virtual {v1, v8, v4, v2, v3}, Lcom/tencent/smtt/export/external/DexLoader;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :cond_1
    if-nez v1, :cond_2

    const/4 v1, -0x3

    goto :goto_1

    :cond_2
    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_3

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_1

    :cond_3
    instance-of v2, v1, Ljava/lang/Throwable;

    if-eqz v2, :cond_4

    invoke-static {}, Lcom/tencent/smtt/sdk/TbsCoreLoadStat;->getInstance()Lcom/tencent/smtt/sdk/TbsCoreLoadStat;

    move-result-object v2

    iget-object v3, v0, Lcom/tencent/smtt/sdk/ba;->a:Landroid/content/Context;

    const/16 v4, 0x148

    check-cast v1, Ljava/lang/Throwable;

    invoke-virtual {v2, v3, v4, v1}, Lcom/tencent/smtt/sdk/TbsCoreLoadStat;->a(Landroid/content/Context;ILjava/lang/Throwable;)V

    const/4 v1, -0x5

    goto :goto_1

    :cond_4
    const/4 v1, -0x4

    :goto_1
    if-gez v1, :cond_6

    iget-object v2, v0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    new-array v3, v3, [Ljava/lang/Object;

    const-string v5, "getLoadFailureDetails"

    invoke-virtual {v2, v8, v5, v4, v3}, Lcom/tencent/smtt/export/external/DexLoader;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ljava/lang/Throwable;

    if-eqz v3, :cond_5

    move-object v3, v2

    check-cast v3, Ljava/lang/Throwable;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "#"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "; cause: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "; th: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/tencent/smtt/sdk/ba;->g:Ljava/lang/String;

    :cond_5
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_7

    check-cast v2, Ljava/lang/String;

    goto :goto_2

    :cond_6
    const/4 v2, 0x0

    :goto_2
    iput-object v2, v0, Lcom/tencent/smtt/sdk/ba;->g:Ljava/lang/String;

    :cond_7
    return v1
.end method

.method private c()V
    .locals 5

    iget-object v0, p0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "3.3.0.1004"

    aput-object v3, v1, v4

    const-string v3, "com.tencent.tbs.tbsshell.TBSShell"

    const-string v4, "setTesSdkVersionName"

    invoke-virtual {v0, v3, v4, v2, v1}, Lcom/tencent/smtt/export/external/DexLoader;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private d()V
    .locals 4

    iget-object v0, p0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    const v1, 0xa9ec

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.tencent.tbs.tbsshell.TBSShell"

    const-string v3, "VERSION"

    invoke-virtual {v0, v2, v3, v1}, Lcom/tencent/smtt/export/external/DexLoader;->setStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    const/4 v1, 0x5

    new-array v2, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-class v3, Ljava/lang/String;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-class v3, [Ljava/lang/Class;

    const/4 v7, 0x3

    aput-object v3, v2, v7

    const-class v3, [Ljava/lang/Object;

    const/4 v8, 0x4

    aput-object v3, v2, v8

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v1, v4

    const-string v3, "com.tencent.smtt.util.CrashTracker"

    aput-object v3, v1, v5

    const-string v5, "getCrashExtraInfo"

    aput-object v5, v1, v6

    const/4 v6, 0x0

    aput-object v6, v1, v7

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v7, v1, v8

    const-string v7, "com.tencent.tbs.tbsshell.WebCoreProxy"

    const-string v8, "invokeStaticMethod"

    invoke-virtual {v0, v7, v8, v2, v1}, Lcom/tencent/smtt/export/external/DexLoader;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    new-array v1, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v5, v6, v1}, Lcom/tencent/smtt/export/external/DexLoader;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ReaderPackName="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/tencent/smtt/sdk/TbsReaderView;->gReaderPackName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ReaderPackVersion="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/tencent/smtt/sdk/TbsReaderView;->gReaderPackVersion:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_1
    if-nez v6, :cond_2

    const-string v6, "X5 core get nothing..."

    :cond_2
    return-object v6
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Z
    .locals 8

    iget-object v0, p0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-class v3, Ljava/lang/String;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-class v3, Landroid/os/Bundle;

    const/4 v7, 0x3

    aput-object v3, v2, v7

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    aput-object p2, v1, v5

    aput-object p3, v1, v6

    aput-object p4, v1, v7

    const-string p1, "com.tencent.tbs.tbsshell.WebCoreProxy"

    const-string p2, "installLocalQbApk"

    invoke-virtual {v0, p1, p2, v2, v1}, Lcom/tencent/smtt/export/external/DexLoader;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return v4

    :cond_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public b()Lcom/tencent/smtt/export/external/DexLoader;
    .locals 1

    iget-object v0, p0, Lcom/tencent/smtt/sdk/ba;->e:Lcom/tencent/smtt/export/external/DexLoader;

    return-object v0
.end method
