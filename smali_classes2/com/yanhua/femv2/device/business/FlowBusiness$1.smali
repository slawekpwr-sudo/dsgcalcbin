.class Lcom/yanhua/femv2/device/business/FlowBusiness$1;
.super Ljava/util/TimerTask;
.source "FlowBusiness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->startConnect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;)V
    .locals 0

    .line 326
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 329
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$000(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    return-void
.end method
