.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->setOnclick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 401
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 404
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReadProfile:Z

    .line 405
    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$700(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z

    move-result p1

    const/4 v1, -0x2

    if-nez p1, :cond_0

    .line 406
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v0, 0x7f1000cc

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Ljava/lang/String;I)V

    goto/16 :goto_4

    .line 408
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mWifiNameEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 409
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 410
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-static {v2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_3

    .line 415
    :cond_1
    :try_start_0
    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isSpecialChar(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_8

    invoke-static {v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isSpecialChar(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto/16 :goto_2

    .line 418
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 419
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$900(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v1, 0x7f10008d

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 420
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 421
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1002(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 422
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v3, 0x7f100094

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->showProcessState(Ljava/lang/String;)V

    .line 423
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1100(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 424
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1200(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 425
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$100(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_6

    const/4 p1, 0x5

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    .line 426
    invoke-static {v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I

    move-result v3

    if-eq p1, v3, :cond_4

    const/4 p1, 0x6

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    .line 427
    invoke-static {v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I

    move-result v3

    if-eq p1, v3, :cond_4

    const/4 p1, 0x7

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    .line 428
    invoke-static {v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I

    move-result v3

    if-eq p1, v3, :cond_4

    const/16 p1, 0x64

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    .line 429
    invoke-static {v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I

    move-result v3

    if-eq p1, v3, :cond_4

    goto :goto_0

    .line 436
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v3, 0x7f10044a

    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->showProcessState(Ljava/lang/String;)V

    .line 437
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mStartBtn:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 438
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 439
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1402(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;I)I

    .line 440
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1502(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 441
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1602(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 442
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothSendCmdedTv:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 443
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectTv:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 444
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectedTv:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 445
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectFailTv:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 446
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1700(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    .line 447
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    goto/16 :goto_4

    .line 449
    :cond_5
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1900(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    goto/16 :goto_4

    .line 431
    :cond_6
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u84dd\u7259\u4e0d\u53ef\u7528: bleStatus="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", !isBindServer.get() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$100(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_7

    goto :goto_1

    :cond_7
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1002(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 433
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->dismissProcessState()V

    .line 434
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v1, 0x7f10007d

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Ljava/lang/String;I)V

    goto :goto_4

    .line 416
    :cond_8
    :goto_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v2, 0x7f100090

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p1

    .line 455
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    goto :goto_4

    .line 412
    :cond_9
    :goto_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$900(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v1, 0x7f1005c4

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showLongMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_a
    :goto_4
    return-void
.end method
