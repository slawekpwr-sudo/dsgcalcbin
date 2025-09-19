.class Lcom/yanhua/femv2/activity/tech/RegisterActivity$4;
.super Ljava/lang/Object;
.source "RegisterActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/RegisterActivity;->onClickGetVCode(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V
    .locals 0

    .line 434
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 4

    .line 443
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->onFinish()V

    .line 444
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 445
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    const v3, 0x7f1001a3

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 446
    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 445
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 437
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->internetVerifyCodeImg:Landroid/widget/ImageView;

    check-cast p1, [B

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method
