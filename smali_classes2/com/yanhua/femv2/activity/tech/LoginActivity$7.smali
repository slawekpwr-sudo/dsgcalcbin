.class Lcom/yanhua/femv2/activity/tech/LoginActivity$7;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity;->onClickGetVCode(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V
    .locals 0

    .line 481
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 488
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    const v0, 0x7f1001a6

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 1

    .line 484
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    const v0, 0x7f1001a7

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
