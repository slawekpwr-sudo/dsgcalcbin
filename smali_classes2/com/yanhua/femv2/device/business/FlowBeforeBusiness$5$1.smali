.class Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5$1;
.super Ljava/lang/Object;
.source "FlowBeforeBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->onResult()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;)V
    .locals 0

    .line 656
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 659
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$relationPath:Ljava/lang/String;

    .line 660
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$relationPath:Ljava/lang/String;

    const-string v2, ".using"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 661
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$relationPath:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 663
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/support/LocalResManager;->checkResSynnew(Ljava/lang/String;)Z

    return-void
.end method
