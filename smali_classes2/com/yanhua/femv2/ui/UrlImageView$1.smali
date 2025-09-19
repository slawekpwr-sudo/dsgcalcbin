.class Lcom/yanhua/femv2/ui/UrlImageView$1;
.super Landroid/os/Handler;
.source "UrlImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/UrlImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/UrlImageView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/UrlImageView;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/UrlImageView$1;->this$0:Lcom/yanhua/femv2/ui/UrlImageView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 25
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 p1, 0x2

    const/4 v1, 0x0

    if-eq v0, p1, :cond_1

    const/4 p1, 0x3

    if-eq v0, p1, :cond_0

    goto :goto_0

    .line 34
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/UrlImageView$1;->this$0:Lcom/yanhua/femv2/ui/UrlImageView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/UrlImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "\u670d\u52a1\u5668\u53d1\u751f\u9519\u8bef"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 31
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/UrlImageView$1;->this$0:Lcom/yanhua/femv2/ui/UrlImageView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/UrlImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "\u7f51\u7edc\u8fde\u63a5\u5931\u8d25\u554a\u554a\u554a\u554a\u554a"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 27
    :cond_2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    .line 28
    iget-object v0, p0, Lcom/yanhua/femv2/ui/UrlImageView$1;->this$0:Lcom/yanhua/femv2/ui/UrlImageView;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/UrlImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method
