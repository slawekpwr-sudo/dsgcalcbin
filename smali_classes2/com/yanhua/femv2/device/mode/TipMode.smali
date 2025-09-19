.class public Lcom/yanhua/femv2/device/mode/TipMode;
.super Ljava/lang/Object;
.source "TipMode.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private desc:Ljava/lang/String;

.field private index:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private pid:Ljava/lang/String;

.field private supid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDesc()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/TipMode;->desc:Ljava/lang/String;

    return-object v0
.end method

.method public getIndex()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/TipMode;->index:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/TipMode;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPid()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/TipMode;->pid:Ljava/lang/String;

    return-object v0
.end method

.method public getSupid()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/TipMode;->supid:Ljava/lang/String;

    return-object v0
.end method

.method public setDesc(Ljava/lang/String;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/TipMode;->desc:Ljava/lang/String;

    return-void
.end method

.method public setIndex(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/TipMode;->index:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/TipMode;->name:Ljava/lang/String;

    return-void
.end method

.method public setPid(Ljava/lang/String;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/TipMode;->pid:Ljava/lang/String;

    return-void
.end method

.method public setSupid(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/TipMode;->supid:Ljava/lang/String;

    return-void
.end method
