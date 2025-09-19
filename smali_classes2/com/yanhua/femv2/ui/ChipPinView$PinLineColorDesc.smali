.class public Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;
.super Ljava/lang/Object;
.source "ChipPinView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/ChipPinView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PinLineColorDesc"
.end annotation


# instance fields
.field private color:I

.field private desc:Ljava/lang/String;

.field private state:I


# direct methods
.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    .line 844
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 845
    iput p1, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->state:I

    .line 846
    iput p2, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->color:I

    .line 847
    iput-object p3, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->desc:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getColor()I
    .locals 1

    .line 859
    iget v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->color:I

    return v0
.end method

.method public getDesc()Ljava/lang/String;
    .locals 1

    .line 867
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->desc:Ljava/lang/String;

    return-object v0
.end method

.method public getState()I
    .locals 1

    .line 851
    iget v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->state:I

    return v0
.end method

.method public setColor(I)V
    .locals 0

    .line 863
    iput p1, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->color:I

    return-void
.end method

.method public setDesc(Ljava/lang/String;)V
    .locals 0

    .line 871
    iput-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->desc:Ljava/lang/String;

    return-void
.end method

.method public setState(I)V
    .locals 0

    .line 855
    iput p1, p0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;->state:I

    return-void
.end method
