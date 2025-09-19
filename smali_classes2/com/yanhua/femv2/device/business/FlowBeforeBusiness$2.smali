.class Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$2;
.super Ljava/lang/Object;
.source "FlowBeforeBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->loadProgramDataACDP2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)V
    .locals 0

    .line 381
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$2;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 385
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$2;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->relationPathfordevdownload:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/LocalResManager;->checkResSynnew(Ljava/lang/String;)Z

    return-void
.end method
