.class public Lcom/yanhua/femv2/model/hex/MenuItem;
.super Ljava/lang/Object;
.source "MenuItem.java"


# instance fields
.field private itemId:I

.field private itemTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Lcom/yanhua/femv2/model/hex/MenuItem;->itemId:I

    .line 12
    iput-object p2, p0, Lcom/yanhua/femv2/model/hex/MenuItem;->itemTitle:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getItemId()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/yanhua/femv2/model/hex/MenuItem;->itemId:I

    return v0
.end method

.method public getItemTitle()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/MenuItem;->itemTitle:Ljava/lang/String;

    return-object v0
.end method

.method public setItemId(I)V
    .locals 0

    .line 20
    iput p1, p0, Lcom/yanhua/femv2/model/hex/MenuItem;->itemId:I

    return-void
.end method

.method public setItemTitle(Ljava/lang/String;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/yanhua/femv2/model/hex/MenuItem;->itemTitle:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MenuItem{itemId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/model/hex/MenuItem;->itemId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", itemTitle=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/model/hex/MenuItem;->itemTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
