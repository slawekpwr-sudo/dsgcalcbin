.class Lio/rong/imkit/fragment/ConversationFragment$19;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Lio/rong/imlib/ICustomServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/fragment/ConversationFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment;)V
    .locals 0

    .line 1026
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .locals 2

    .line 1082
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2600(Lio/rong/imkit/fragment/ConversationFragment;)Z

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0}, Lio/rong/imkit/fragment/ConversationFragment;->onCustomServiceWarning(Ljava/lang/String;ZZ)V

    return-void
.end method

.method public onModeChanged(Lio/rong/imlib/model/CustomServiceMode;)V
    .locals 3

    .line 1087
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1100(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1800(Lio/rong/imkit/fragment/ConversationFragment;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 1090
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1100(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imkit/RongExtension;->setExtensionBarMode(Lio/rong/imlib/model/CustomServiceMode;)V

    .line 1091
    sget-object v0, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_HUMAN:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/CustomServiceMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    sget-object v0, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_HUMAN_FIRST:Lio/rong/imlib/model/CustomServiceMode;

    .line 1092
    invoke-virtual {p1, v0}, Lio/rong/imlib/model/CustomServiceMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1102
    :cond_1
    sget-object v0, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_NO_SERVICE:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/CustomServiceMode;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1103
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2702(Lio/rong/imkit/fragment/ConversationFragment;Z)Z

    goto :goto_1

    .line 1093
    :cond_2
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object p1

    iget p1, p1, Lio/rong/imlib/CustomServiceConfig;->userTipTime:I

    if-lez p1, :cond_3

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object p1

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->userTipWord:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 1094
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object v0

    iget v0, v0, Lio/rong/imlib/CustomServiceConfig;->userTipTime:I

    mul-int/lit8 v0, v0, 0x3c

    mul-int/lit16 v0, v0, 0x3e8

    invoke-static {p1, v1, v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2900(Lio/rong/imkit/fragment/ConversationFragment;II)V

    .line 1096
    :cond_3
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object p1

    iget p1, p1, Lio/rong/imlib/CustomServiceConfig;->adminTipTime:I

    if-lez p1, :cond_4

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object p1

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->adminTipWord:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 1097
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object v2

    iget v2, v2, Lio/rong/imlib/CustomServiceConfig;->adminTipTime:I

    mul-int/lit8 v2, v2, 0x3c

    mul-int/lit16 v2, v2, 0x3e8

    invoke-static {p1, v0, v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$2900(Lio/rong/imkit/fragment/ConversationFragment;II)V

    .line 1100
    :cond_4
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2602(Lio/rong/imkit/fragment/ConversationFragment;Z)Z

    .line 1101
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1, v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2702(Lio/rong/imkit/fragment/ConversationFragment;Z)Z

    :cond_5
    :goto_1
    return-void
.end method

.method public onPullEvaluation(Ljava/lang/String;)V
    .locals 4

    .line 1123
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$3200(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/CSEvaluateDialog;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1124
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    const/4 v1, 0x1

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2600(Lio/rong/imkit/fragment/ConversationFragment;)Z

    move-result v2

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v3}, Lio/rong/imkit/fragment/ConversationFragment;->access$2700(Lio/rong/imkit/fragment/ConversationFragment;)Z

    move-result v3

    invoke-virtual {v0, v1, p1, v2, v3}, Lio/rong/imkit/fragment/ConversationFragment;->onCustomServiceEvaluation(ZLjava/lang/String;ZZ)Z

    :cond_0
    return-void
.end method

.method public onQuit(Ljava/lang/String;)V
    .locals 2

    const-string v0, "ConversationFragment"

    const-string v1, "CustomService onQuit."

    .line 1109
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1110
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {v0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1113
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object v0

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->evaEntryPoint:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_END:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    invoke-virtual {v0, v1}, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    .line 1114
    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2600(Lio/rong/imkit/fragment/ConversationFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1115
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$3000(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)V

    goto :goto_0

    .line 1117
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$3100(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onSelectGroup(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/CSGroupItem;",
            ">;)V"
        }
    .end annotation

    .line 1130
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {v0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->onSelectCustomerServiceGroup(Ljava/util/List;)V

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/CustomServiceConfig;)V
    .locals 5

    .line 1029
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2502(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imlib/CustomServiceConfig;)Lio/rong/imlib/CustomServiceConfig;

    .line 1031
    iget-boolean v0, p1, Lio/rong/imlib/CustomServiceConfig;->isBlack:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1032
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    sget v2, Lio/rong/imkit/R$string;->rc_blacklist_prompt:I

    invoke-virtual {v0, v2}, Lio/rong/imkit/fragment/ConversationFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v3}, Lio/rong/imkit/fragment/ConversationFragment;->access$2600(Lio/rong/imkit/fragment/ConversationFragment;)Z

    move-result v3

    invoke-virtual {v0, v2, v1, v3}, Lio/rong/imkit/fragment/ConversationFragment;->onCustomServiceWarning(Ljava/lang/String;ZZ)V

    .line 1034
    :cond_0
    iget-boolean v0, p1, Lio/rong/imlib/CustomServiceConfig;->robotSessionNoEva:Z

    if-eqz v0, :cond_1

    .line 1035
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2702(Lio/rong/imkit/fragment/ConversationFragment;Z)Z

    .line 1036
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setEvaluateForRobot(Z)V

    .line 1039
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1100(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1040
    iget-object v0, p1, Lio/rong/imlib/CustomServiceConfig;->evaEntryPoint:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    sget-object v2, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_EXTENSION:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    invoke-virtual {v0, v2}, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1041
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1100(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object v0

    new-instance v2, Lio/rong/imkit/widget/provider/EvaluatePlugin;

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v3}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object v3

    iget-boolean v3, v3, Lio/rong/imlib/CustomServiceConfig;->isReportResolveStatus:Z

    invoke-direct {v2, v3}, Lio/rong/imkit/widget/provider/EvaluatePlugin;-><init>(Z)V

    invoke-virtual {v0, v2}, Lio/rong/imkit/RongExtension;->addPlugin(Lio/rong/imkit/plugin/IPluginModule;)V

    .line 1044
    :cond_2
    iget-boolean v0, p1, Lio/rong/imlib/CustomServiceConfig;->isDisableLocation:Z

    if-eqz v0, :cond_5

    .line 1045
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1100(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->getPluginModules()Ljava/util/List;

    move-result-object v0

    const/4 v2, 0x0

    move-object v3, v2

    const/4 v2, 0x0

    .line 1047
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_4

    .line 1048
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Lio/rong/imkit/plugin/DefaultLocationPlugin;

    if-eqz v4, :cond_3

    .line 1049
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/plugin/IPluginModule;

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    if-eqz v3, :cond_5

    .line 1053
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1100(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object v0

    invoke-virtual {v0, v3}, Lio/rong/imkit/RongExtension;->removePlugin(Lio/rong/imkit/plugin/IPluginModule;)V

    .line 1058
    :cond_5
    iget-object v0, p1, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v2, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v0, v2}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1060
    :try_start_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/RongContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lio/rong/imkit/R$bool;->rc_stop_custom_service_when_quit:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    invoke-static {v0, v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$2802(Lio/rong/imkit/fragment/ConversationFragment;Z)Z
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1062
    invoke-virtual {v0}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    goto :goto_1

    .line 1065
    :cond_6
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-object v2, p1, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v3, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->SUSPEND:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v2, v3}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v0, v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$2802(Lio/rong/imkit/fragment/ConversationFragment;Z)Z

    .line 1068
    :goto_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    if-ge v1, v0, :cond_8

    .line 1069
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v0

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIMessage;

    .line 1070
    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    instance-of v2, v2, Lio/rong/message/CSPullLeaveMessage;

    if-eqz v2, :cond_7

    .line 1071
    invoke-virtual {v0, p1}, Lio/rong/imkit/model/UIMessage;->setCsConfig(Lio/rong/imlib/CustomServiceConfig;)V

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1074
    :cond_8
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    .line 1075
    iget-object v0, p1, Lio/rong/imlib/CustomServiceConfig;->announceMsg:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 1076
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$19;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-object v1, p1, Lio/rong/imlib/CustomServiceConfig;->announceMsg:Ljava/lang/String;

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->announceClickUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lio/rong/imkit/fragment/ConversationFragment;->onShowAnnounceView(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    return-void
.end method
