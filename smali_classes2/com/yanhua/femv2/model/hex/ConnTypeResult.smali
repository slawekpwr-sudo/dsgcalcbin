.class public Lcom/yanhua/femv2/model/hex/ConnTypeResult;
.super Ljava/lang/Object;
.source "ConnTypeResult.java"


# instance fields
.field private index:I

.field private isCancel:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-boolean p1, p0, Lcom/yanhua/femv2/model/hex/ConnTypeResult;->isCancel:Z

    return-void
.end method

.method public constructor <init>(ZI)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-boolean p1, p0, Lcom/yanhua/femv2/model/hex/ConnTypeResult;->isCancel:Z

    .line 13
    iput p2, p0, Lcom/yanhua/femv2/model/hex/ConnTypeResult;->index:I

    return-void
.end method


# virtual methods
.method public getIndex()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/yanhua/femv2/model/hex/ConnTypeResult;->index:I

    return v0
.end method

.method public isCancel()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/yanhua/femv2/model/hex/ConnTypeResult;->isCancel:Z

    return v0
.end method

.method public setCancel(Z)V
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/yanhua/femv2/model/hex/ConnTypeResult;->isCancel:Z

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 21
    iput p1, p0, Lcom/yanhua/femv2/model/hex/ConnTypeResult;->index:I

    return-void
.end method
