.class public Lcom/yanhua/femv2/xml/xml/XMLModeTemp;
.super Ljava/lang/Object;
.source "XMLModeTemp.java"


# instance fields
.field private muen1:Ljava/lang/String;

.field private muen2:Ljava/lang/String;

.field private muen3:Ljava/lang/String;

.field private muens:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            ">;"
        }
    .end annotation
.end field

.field private n:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->muens:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getMuen1()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->muen1:Ljava/lang/String;

    return-object v0
.end method

.method public getMuen2()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->muen2:Ljava/lang/String;

    return-object v0
.end method

.method public getMuen3()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->muen3:Ljava/lang/String;

    return-object v0
.end method

.method public getMuens()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->muens:Ljava/util/List;

    return-object v0
.end method

.method public getN()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->n:Ljava/lang/String;

    return-object v0
.end method

.method public setMuen1(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->muen1:Ljava/lang/String;

    return-void
.end method

.method public setMuen2(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->muen2:Ljava/lang/String;

    return-void
.end method

.method public setMuen3(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->muen3:Ljava/lang/String;

    return-void
.end method

.method public setMuens(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            ">;)V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->muens:Ljava/util/List;

    return-void
.end method

.method public setN(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->n:Ljava/lang/String;

    return-void
.end method
