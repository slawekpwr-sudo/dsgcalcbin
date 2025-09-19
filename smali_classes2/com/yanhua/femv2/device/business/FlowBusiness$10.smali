.class Lcom/yanhua/femv2/device/business/FlowBusiness$10;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->sendHexData2Dev(B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$p:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;I)V
    .locals 0

    .line 2271
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$10;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$10;->val$p:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2277
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$10;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$10;->val$p:I

    int-to-byte v1, v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$500(Lcom/yanhua/femv2/device/business/FlowBusiness;B)V

    return-void
.end method
