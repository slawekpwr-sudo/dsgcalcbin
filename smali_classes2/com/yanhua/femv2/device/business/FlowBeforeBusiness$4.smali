.class Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;
.super Ljava/lang/Object;
.source "FlowBeforeBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->readAndSendDevFile([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

.field final synthetic val$filePath:Ljava/lang/String;

.field final synthetic val$licenseData:[B

.field final synthetic val$relationPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 0

    .line 619
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;->val$relationPath:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;->val$filePath:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;->val$licenseData:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 622
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;->val$relationPath:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;->val$filePath:Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;->val$licenseData:[B

    invoke-static {v0, v1, v2, v3}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$500(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;Ljava/lang/String;[B)V

    return-void
.end method
