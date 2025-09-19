.class Lcom/youdao/sdk/app/other/e$a;
.super Landroid/os/Handler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/youdao/sdk/app/other/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/youdao/sdk/app/other/e;


# direct methods
.method constructor <init>(Lcom/youdao/sdk/app/other/e;)V
    .locals 0

    .line 319
    iput-object p1, p0, Lcom/youdao/sdk/app/other/e$a;->a:Lcom/youdao/sdk/app/other/e;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7

    .line 326
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x10

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 327
    iget-object p1, p0, Lcom/youdao/sdk/app/other/e$a;->a:Lcom/youdao/sdk/app/other/e;

    invoke-static {p1}, Lcom/youdao/sdk/app/other/e;->a(Lcom/youdao/sdk/app/other/e;)Lcom/youdao/sdk/app/other/d;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/youdao/sdk/app/other/e$a;->a:Lcom/youdao/sdk/app/other/e;

    invoke-static {p1}, Lcom/youdao/sdk/app/other/e;->a(Lcom/youdao/sdk/app/other/e;)Lcom/youdao/sdk/app/other/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/youdao/sdk/app/other/d;->a()I

    move-result p1

    if-lt p1, v1, :cond_3

    .line 328
    iget-object p1, p0, Lcom/youdao/sdk/app/other/e$a;->a:Lcom/youdao/sdk/app/other/e;

    invoke-static {p1}, Lcom/youdao/sdk/app/other/e;->b(Lcom/youdao/sdk/app/other/e;)V

    goto :goto_0

    .line 330
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 331
    iget-object p1, p0, Lcom/youdao/sdk/app/other/e$a;->a:Lcom/youdao/sdk/app/other/e;

    invoke-static {p1}, Lcom/youdao/sdk/app/other/e;->b(Lcom/youdao/sdk/app/other/e;)V

    goto :goto_0

    .line 332
    :cond_1
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_3

    .line 333
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 334
    iget-object v0, p0, Lcom/youdao/sdk/app/other/e$a;->a:Lcom/youdao/sdk/app/other/e;

    invoke-static {v0}, Lcom/youdao/sdk/app/other/e;->a(Lcom/youdao/sdk/app/other/e;)Lcom/youdao/sdk/app/other/d;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 335
    iget-object v0, p0, Lcom/youdao/sdk/app/other/e$a;->a:Lcom/youdao/sdk/app/other/e;

    invoke-static {v0}, Lcom/youdao/sdk/app/other/e;->a(Lcom/youdao/sdk/app/other/e;)Lcom/youdao/sdk/app/other/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/d;->a()I

    move-result v0

    const/16 v3, 0x200

    if-ge v0, v3, :cond_3

    .line 337
    iget-object v3, p0, Lcom/youdao/sdk/app/other/e$a;->a:Lcom/youdao/sdk/app/other/e;

    invoke-static {v3}, Lcom/youdao/sdk/app/other/e;->a(Lcom/youdao/sdk/app/other/e;)Lcom/youdao/sdk/app/other/d;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/youdao/sdk/app/other/d;->a(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    if-lez p1, :cond_3

    if-lt v0, v1, :cond_2

    .line 339
    iget-object p1, p0, Lcom/youdao/sdk/app/other/e$a;->a:Lcom/youdao/sdk/app/other/e;

    invoke-static {p1}, Lcom/youdao/sdk/app/other/e;->b(Lcom/youdao/sdk/app/other/e;)V

    goto :goto_0

    :cond_2
    if-nez v0, :cond_3

    .line 341
    invoke-virtual {p0, v2}, Lcom/youdao/sdk/app/other/e$a;->removeMessages(I)V

    const-wide/16 v0, 0x3a98

    .line 342
    invoke-virtual {p0, v2, v0, v1}, Lcom/youdao/sdk/app/other/e$a;->sendEmptyMessageDelayed(IJ)Z

    :cond_3
    :goto_0
    return-void
.end method
