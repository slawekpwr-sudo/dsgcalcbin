.class public Lcom/yanhua/femv2/device/mode/Request2Js;
.super Ljava/lang/Object;
.source "Request2Js.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private action:I

.field private callbackId:Ljava/lang/String;

.field private mReq:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lcom/yanhua/femv2/device/mode/Request2Js;->action:I

    .line 19
    iput-object p2, p0, Lcom/yanhua/femv2/device/mode/Request2Js;->mReq:Ljava/lang/String;

    .line 20
    iput-object p3, p0, Lcom/yanhua/femv2/device/mode/Request2Js;->callbackId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAction()I
    .locals 1

    .line 24
    iget v0, p0, Lcom/yanhua/femv2/device/mode/Request2Js;->action:I

    return v0
.end method

.method public getCallbackId()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/Request2Js;->callbackId:Ljava/lang/String;

    return-object v0
.end method

.method public getReq()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/Request2Js;->mReq:Ljava/lang/String;

    return-object v0
.end method

.method public setAction(I)V
    .locals 0

    .line 28
    iput p1, p0, Lcom/yanhua/femv2/device/mode/Request2Js;->action:I

    return-void
.end method

.method public setCallbackId(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/Request2Js;->callbackId:Ljava/lang/String;

    return-void
.end method

.method public setReq(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/Request2Js;->mReq:Ljava/lang/String;

    return-void
.end method
