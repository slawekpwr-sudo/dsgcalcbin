.class public Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;
.super Ljava/lang/Object;
.source "ChipPinView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/ChipPinView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PinDescInfo"
.end annotation


# instance fields
.field private isNot:Z

.field private pinDesc:Ljava/lang/String;

.field private pinNo:I

.field private pinState:I


# direct methods
.method public constructor <init>(IILjava/lang/String;Z)V
    .locals 0

    .line 799
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 800
    iput p1, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->pinNo:I

    .line 801
    iput p2, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->pinState:I

    .line 802
    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->pinDesc:Ljava/lang/String;

    .line 803
    iput-boolean p4, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->isNot:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;)Z
    .locals 0

    .line 793
    iget-boolean p0, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->isNot:Z

    return p0
.end method


# virtual methods
.method public getPinDesc()Ljava/lang/String;
    .locals 1

    .line 823
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->pinDesc:Ljava/lang/String;

    return-object v0
.end method

.method public getPinNo()I
    .locals 1

    .line 807
    iget v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->pinNo:I

    return v0
.end method

.method public getPinState()I
    .locals 1

    .line 815
    iget v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->pinState:I

    return v0
.end method

.method public isNot()Z
    .locals 1

    .line 831
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->isNot:Z

    return v0
.end method

.method public setNot(Z)V
    .locals 0

    .line 835
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->isNot:Z

    return-void
.end method

.method public setPinDesc(Ljava/lang/String;)V
    .locals 0

    .line 827
    iput-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->pinDesc:Ljava/lang/String;

    return-void
.end method

.method public setPinNo(I)V
    .locals 0

    .line 811
    iput p1, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->pinNo:I

    return-void
.end method

.method public setPinState(I)V
    .locals 0

    .line 819
    iput p1, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;->pinState:I

    return-void
.end method
