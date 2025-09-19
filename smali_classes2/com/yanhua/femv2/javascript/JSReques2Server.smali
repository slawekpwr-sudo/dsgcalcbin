.class public Lcom/yanhua/femv2/javascript/JSReques2Server;
.super Ljava/lang/Object;
.source "JSReques2Server.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private action:I

.field private callbackId:Ljava/lang/String;

.field private mReq:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput p1, p0, Lcom/yanhua/femv2/javascript/JSReques2Server;->action:I

    .line 18
    iput-object p2, p0, Lcom/yanhua/femv2/javascript/JSReques2Server;->mReq:Ljava/lang/String;

    .line 19
    iput-object p3, p0, Lcom/yanhua/femv2/javascript/JSReques2Server;->callbackId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAction()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/yanhua/femv2/javascript/JSReques2Server;->action:I

    return v0
.end method

.method public getCallbackId()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/javascript/JSReques2Server;->callbackId:Ljava/lang/String;

    return-object v0
.end method

.method public getReq()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/yanhua/femv2/javascript/JSReques2Server;->mReq:Ljava/lang/String;

    return-object v0
.end method

.method public setAction(I)V
    .locals 0

    .line 27
    iput p1, p0, Lcom/yanhua/femv2/javascript/JSReques2Server;->action:I

    return-void
.end method

.method public setCallbackId(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/javascript/JSReques2Server;->callbackId:Ljava/lang/String;

    return-void
.end method

.method public setReq(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/yanhua/femv2/javascript/JSReques2Server;->mReq:Ljava/lang/String;

    return-void
.end method
