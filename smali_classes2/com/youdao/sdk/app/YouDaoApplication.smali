.class public Lcom/youdao/sdk/app/YouDaoApplication;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static application:Lcom/youdao/sdk/app/YouDaoApplication; = null

.field private static isForeignVersion:Z = false

.field public static mAppKey:Ljava/lang/String;

.field private static mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "dict-parser"

    .line 41
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lcom/youdao/sdk/app/YouDaoApplication;->mContext:Landroid/content/Context;

    .line 46
    sput-object p2, Lcom/youdao/sdk/app/YouDaoApplication;->mAppKey:Ljava/lang/String;

    .line 48
    invoke-direct {p0}, Lcom/youdao/sdk/app/YouDaoApplication;->init()V

    return-void
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1

    .line 78
    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public static hasInit()Z
    .locals 1

    .line 58
    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->application:Lcom/youdao/sdk/app/YouDaoApplication;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->mAppKey:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private init()V
    .locals 1

    .line 52
    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/youdao/sdk/app/Stats;->init(Landroid/content/Context;)V

    .line 53
    invoke-static {}, Lcom/youdao/sdk/app/Stats;->checkAndUpload()V

    .line 54
    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/youdao/sdk/app/Auth;->valid(Landroid/content/Context;)V

    return-void
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 68
    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->application:Lcom/youdao/sdk/app/YouDaoApplication;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 69
    :cond_0
    new-instance v0, Lcom/youdao/sdk/app/YouDaoApplication;

    invoke-direct {v0, p0, p1}, Lcom/youdao/sdk/app/YouDaoApplication;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->application:Lcom/youdao/sdk/app/YouDaoApplication;

    :cond_1
    return-void
.end method

.method public static isForeignVersion()Z
    .locals 1

    .line 33
    sget-boolean v0, Lcom/youdao/sdk/app/YouDaoApplication;->isForeignVersion:Z

    return v0
.end method


# virtual methods
.method public getAppKey()Ljava/lang/String;
    .locals 1

    .line 74
    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->mAppKey:Ljava/lang/String;

    return-object v0
.end method
