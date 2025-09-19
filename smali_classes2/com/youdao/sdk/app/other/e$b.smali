.class Lcom/youdao/sdk/app/other/e$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/youdao/sdk/app/other/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field a:Landroid/os/Handler;

.field final synthetic b:Lcom/youdao/sdk/app/other/e;


# direct methods
.method private constructor <init>(Lcom/youdao/sdk/app/other/e;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/youdao/sdk/app/other/e$b;->b:Lcom/youdao/sdk/app/other/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 250
    iput-object p1, p0, Lcom/youdao/sdk/app/other/e$b;->a:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Lcom/youdao/sdk/app/other/e;Lcom/youdao/sdk/app/other/f;)V
    .locals 0

    .line 249
    invoke-direct {p0, p1}, Lcom/youdao/sdk/app/other/e$b;-><init>(Lcom/youdao/sdk/app/other/e;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 254
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 255
    new-instance v0, Lcom/youdao/sdk/app/other/e$a;

    iget-object v1, p0, Lcom/youdao/sdk/app/other/e$b;->b:Lcom/youdao/sdk/app/other/e;

    invoke-direct {v0, v1}, Lcom/youdao/sdk/app/other/e$a;-><init>(Lcom/youdao/sdk/app/other/e;)V

    iput-object v0, p0, Lcom/youdao/sdk/app/other/e$b;->a:Landroid/os/Handler;

    .line 256
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method
