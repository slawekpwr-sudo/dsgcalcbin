.class Lcom/yanhua/femv2/device/business/FlowBusiness$4;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->commandHandler_6202([B)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$params:Lcom/loopj/android/http/RequestParams;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Lcom/loopj/android/http/RequestParams;)V
    .locals 0

    .line 1034
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$4;->val$params:Lcom/loopj/android/http/RequestParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1037
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getUserLogUploadURL()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$4;->val$params:Lcom/loopj/android/http/RequestParams;

    new-instance v2, Lcom/yanhua/femv2/device/business/FlowBusiness$4$1;

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-direct {v2, p0, v3}, Lcom/yanhua/femv2/device/business/FlowBusiness$4$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness$4;Landroid/content/Context;)V

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/net/http/HTTPClient;->post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method
