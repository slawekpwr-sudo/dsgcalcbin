.class Lcom/yanhua/femv2/activity/SwitchServerActivity$2$1;
.super Ljava/lang/Object;
.source "SwitchServerActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/utils/DialogUtils$CallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SwitchServerActivity$2;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/SwitchServerActivity$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SwitchServerActivity$2;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/SwitchServerActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()V
    .locals 0

    return-void
.end method

.method public onSure()V
    .locals 1

    .line 105
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/utils/DialogUtils;->hideTip()V

    return-void
.end method
