.class public Lcom/youdao/sdk/chdict/other/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Lcom/youdao/sdk/chdict/other/d;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/security/db/data.db"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/chdict/other/g;->a:Ljava/lang/String;

    .line 30
    new-instance v0, Lcom/youdao/sdk/chdict/other/d;

    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/youdao/sdk/chdict/other/d;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/youdao/sdk/chdict/other/g;->b:Lcom/youdao/sdk/chdict/other/d;

    return-void
.end method


# virtual methods
.method public a(Landroid/database/sqlite/SQLiteDatabase;)Lcom/youdao/sdk/chdict/other/e;
    .locals 1

    .line 34
    new-instance v0, Lcom/youdao/sdk/chdict/other/e;

    invoke-direct {v0, p1}, Lcom/youdao/sdk/chdict/other/e;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    return-object v0
.end method
