.class public Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;
.super Ljava/lang/Object;
.source "PinConfig.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/xml/mode/PinConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Pin"
.end annotation


# instance fields
.field private mark:Ljava/lang/String;

.field private pinClase:I

.field private pinName:Ljava/lang/String;

.field private pinNum:Ljava/lang/String;

.field private pinStatusOffset:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMark()Ljava/lang/String;
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->mark:Ljava/lang/String;

    return-object v0
.end method

.method public getPinClase()I
    .locals 1

    .line 190
    iget v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->pinClase:I

    return v0
.end method

.method public getPinName()Ljava/lang/String;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->pinName:Ljava/lang/String;

    return-object v0
.end method

.method public getPinNum()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->pinNum:Ljava/lang/String;

    return-object v0
.end method

.method public getPinStatusOffset()I
    .locals 1

    .line 198
    iget v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->pinStatusOffset:I

    return v0
.end method

.method public setMark(Ljava/lang/String;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->mark:Ljava/lang/String;

    return-void
.end method

.method public setPinClase(I)V
    .locals 0

    .line 194
    iput p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->pinClase:I

    return-void
.end method

.method public setPinName(Ljava/lang/String;)V
    .locals 0

    .line 178
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->pinName:Ljava/lang/String;

    return-void
.end method

.method public setPinNum(Ljava/lang/String;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->pinNum:Ljava/lang/String;

    return-void
.end method

.method public setPinStatusOffset(I)V
    .locals 0

    .line 202
    iput p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->pinStatusOffset:I

    return-void
.end method
