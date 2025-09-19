.class Lcom/yanhua/femv2/activity/FlowControl$1$1;
.super Ljava/lang/Object;
.source "FlowControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FlowControl$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/FlowControl$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FlowControl$1;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$1$1;->this$1:Lcom/yanhua/femv2/activity/FlowControl$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 159
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$1$1;->this$1:Lcom/yanhua/femv2/activity/FlowControl$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/FlowControl$1;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl$1$1;->this$1:Lcom/yanhua/femv2/activity/FlowControl$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/FlowControl$1;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/FlowControl;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100517

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/FlowControl;->access$100(Lcom/yanhua/femv2/activity/FlowControl;Ljava/lang/String;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    .line 160
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/FlowControl$1$1;->this$1:Lcom/yanhua/femv2/activity/FlowControl$1;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/FlowControl$1;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-direct {v1, v2}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/yanhua/femv2/activity/FlowControl$1$1;->this$1:Lcom/yanhua/femv2/activity/FlowControl$1;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/FlowControl$1;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    .line 161
    invoke-virtual {v2}, Lcom/yanhua/femv2/activity/FlowControl;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10054a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object v1

    .line 162
    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setTvContent(Ljava/lang/CharSequence;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 163
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setTvContent(Z)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object v0

    .line 164
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->sheCheckboxShowState(Z)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object v0

    .line 165
    invoke-static {}, Lcom/yanhua/femv2/activity/FlowControl;->access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v1

    const-string v2, "software_self_start"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setCheckBoxStatus(Z)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/FlowControl$1$1$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/FlowControl$1$1$3;-><init>(Lcom/yanhua/femv2/activity/FlowControl$1$1;)V

    .line 166
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setCheckClickListener(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object v0

    const v1, 0x7f060046

    .line 172
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setTitleTextColor(I)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl$1$1;->this$1:Lcom/yanhua/femv2/activity/FlowControl$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/FlowControl$1;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    .line 173
    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/FlowControl;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100539

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/FlowControl$1$1$2;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/FlowControl$1$1$2;-><init>(Lcom/yanhua/femv2/activity/FlowControl$1$1;)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setPositiveButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl$1$1;->this$1:Lcom/yanhua/femv2/activity/FlowControl$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/FlowControl$1;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    .line 180
    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/FlowControl;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1000c7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/FlowControl$1$1$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/FlowControl$1$1$1;-><init>(Lcom/yanhua/femv2/activity/FlowControl$1$1;)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setNegativeButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object v0

    .line 186
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->create()Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->show()V

    return-void
.end method
