.class Lcom/yanhua/femv2/device/business/FlowBusiness$12;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->getTipDataFromServer()V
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

    .line 2614
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$12;->val$params:Lcom/loopj/android/http/RequestParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2618
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getCCDP2server()Ljava/lang/String;

    move-result-object v0

    .line 2619
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$12;->val$params:Lcom/loopj/android/http/RequestParams;

    new-instance v2, Lcom/yanhua/femv2/net/http/BinaryResponse;

    new-instance v3, Lcom/yanhua/femv2/device/business/FlowBusiness$12$1;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$12$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness$12;)V

    invoke-direct {v2, v3}, Lcom/yanhua/femv2/net/http/BinaryResponse;-><init>(Lcom/yanhua/femv2/net/http/IResponseStub;)V

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/net/http/HTTPClient;->post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method
