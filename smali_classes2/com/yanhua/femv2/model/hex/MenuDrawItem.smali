.class public Lcom/yanhua/femv2/model/hex/MenuDrawItem;
.super Lcom/yanhua/femv2/model/hex/MenuItem;
.source "MenuDrawItem.java"


# static fields
.field public static final STATE_INVALIDATE:I = 0x2

.field public static final STATE_NORMAL:I = 0x0

.field public static final STATE_PRESS:I = 0x1


# instance fields
.field private itemRect:Landroid/graphics/Rect;

.field private itemState:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/yanhua/femv2/model/hex/MenuItem;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;ILandroid/graphics/Rect;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/model/hex/MenuItem;-><init>(ILjava/lang/String;)V

    .line 23
    iput p3, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemState:I

    .line 24
    iput-object p4, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemRect:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public getItemRect()Landroid/graphics/Rect;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getItemState()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemState:I

    return v0
.end method

.method public isPointInRect(Landroid/graphics/Point;)Z
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemRect:Landroid/graphics/Rect;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget v0, p1, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    if-lt v0, v1, :cond_0

    iget v0, p1, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    if-gt v0, v1, :cond_0

    iget v0, p1, Landroid/graphics/Point;->y:I

    iget-object v1, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    if-lt v0, v1, :cond_0

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public setItemRect(Landroid/graphics/Rect;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemRect:Landroid/graphics/Rect;

    return-void
.end method

.method public setItemState(I)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemState:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lcom/yanhua/femv2/model/hex/MenuItem;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "MenuDrawItem{itemState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", itemRect="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/model/hex/MenuDrawItem;->itemRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
