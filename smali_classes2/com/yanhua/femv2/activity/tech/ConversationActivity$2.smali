.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$2;
.super Ljava/lang/Object;
.source "ConversationActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ConversationActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Object;)V
    .locals 1

    .line 197
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Join group failed."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    const v0, 0x7f100168

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public success(Ljava/lang/Object;)V
    .locals 1

    .line 191
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Join group success."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    const v0, 0x7f100537

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
