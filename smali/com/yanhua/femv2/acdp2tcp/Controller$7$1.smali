.class Lcom/yanhua/femv2/acdp2tcp/Controller$7$1;
.super Ljava/lang/Object;
.source "Controller.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2tcp/Controller$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/acdp2tcp/Controller$7;

.field final synthetic val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2tcp/Controller$7;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 604
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$7$1;->this$1:Lcom/yanhua/femv2/acdp2tcp/Controller$7;

    iput-object p2, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$7$1;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    .line 607
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$7$1;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 608
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$7$1;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_0
    const-string p1, "last_bind_dev_id"

    if-nez p4, :cond_1

    .line 611
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p2

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p2

    iget-object p3, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$7$1;->this$1:Lcom/yanhua/femv2/acdp2tcp/Controller$7;

    iget-object p3, p3, Lcom/yanhua/femv2/acdp2tcp/Controller$7;->val$deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 612
    invoke-virtual {p3}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    .line 613
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    sget-object p2, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_CHINA:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/common/AppContext;->setLanguage(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    if-ne p2, p4, :cond_2

    .line 615
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p2

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p2

    const-string p3, ""

    .line 616
    invoke-virtual {p2, p1, p3}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_2
    :goto_0
    return-void
.end method
