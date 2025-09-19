.class Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;
.super Ljava/lang/Object;
.source "UpdatePasswordActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->onClickUpdateBtn(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;

.field final synthetic val$newPsw:Ljava/lang/CharSequence;

.field final synthetic val$userId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;Ljava/lang/String;Ljava/lang/CharSequence;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;->val$userId:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;->val$newPsw:Ljava/lang/CharSequence;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 97
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;

    const v0, 0x7f1000b4

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 2

    .line 85
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;

    const v0, 0x7f1000b5

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;I)V

    .line 86
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;->val$userId:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;->val$newPsw:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateLoginPassword(ILjava/lang/String;)I

    const-wide/16 v0, 0x3e8

    .line 88
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 90
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 92
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->finish()V

    return-void
.end method
