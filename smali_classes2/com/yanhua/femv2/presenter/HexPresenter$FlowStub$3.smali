.class Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;
.super Ljava/lang/Object;
.source "HexPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

.field final synthetic val$action:I

.field final synthetic val$data:Ljava/lang/String;

.field final synthetic val$extra:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;ILjava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iput p2, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$action:I

    iput-object p3, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$data:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$extra:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 260
    iget v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$action:I

    const v1, -0xffffff9

    if-eq v0, v1, :cond_3

    const/16 v1, 0x3ef

    if-eq v0, v1, :cond_2

    const/16 v1, 0x3e9

    if-eq v0, v1, :cond_1

    const/16 v1, 0x3ea

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 289
    :pswitch_0
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissBussinessStateDlg()V

    goto/16 :goto_0

    .line 286
    :pswitch_1
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$extra:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showCheckPinState(Ljava/util/Map;)V

    goto/16 :goto_0

    .line 283
    :pswitch_2
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$data:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$extra:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showMoreDlg(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 276
    :pswitch_3
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$data:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->setProgressPercent(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 278
    sget-object v1, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "sendAppDataToJavascript"

    invoke-static {v1, v3, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    goto :goto_0

    .line 272
    :pswitch_4
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showProgress(Ljava/lang/String;)V

    goto :goto_0

    .line 297
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->updateBussinessState(Ljava/lang/String;)V

    goto :goto_0

    .line 269
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->updateBussinessState(Ljava/lang/String;)V

    goto :goto_0

    .line 262
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$100(Lcom/yanhua/femv2/presenter/HexPresenter;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 263
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->bussinessExcption(Ljava/lang/String;)V

    .line 265
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->shutDown()V

    goto :goto_0

    .line 292
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->this$1:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    iget-object v0, v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;->val$extra:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showEditorData(Ljava/util/List;)V

    :cond_4
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch -0x10000000
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
