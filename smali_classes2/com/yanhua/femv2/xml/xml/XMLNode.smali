.class public Lcom/yanhua/femv2/xml/xml/XMLNode;
.super Ljava/lang/Object;
.source "XMLNode.java"


# instance fields
.field private privateAttr:Ljava/lang/String;

.field private privateChild:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            ">;"
        }
    .end annotation
.end field

.field private privateMark:Ljava/lang/String;

.field private privateN:Z

.field private privateNumber:I

.field private privateParent:Lcom/yanhua/femv2/xml/xml/XMLNode;

.field private privateValue:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 79
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setParent(Lcom/yanhua/femv2/xml/xml/XMLNode;)V

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setChild(Ljava/util/ArrayList;)V

    const/4 v0, -0x1

    .line 81
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setNumber(I)V

    const-string v0, ""

    .line 82
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setMark(Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setAttr(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setValue(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 85
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setN(Z)V

    return-void
.end method


# virtual methods
.method public final getAttr()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateAttr:Ljava/lang/String;

    return-object v0
.end method

.method public final getChild()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            ">;"
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateChild:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final getMark()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateMark:Ljava/lang/String;

    return-object v0
.end method

.method public final getN()Z
    .locals 1

    .line 71
    iget-boolean v0, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateN:Z

    return v0
.end method

.method public final getNumber()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateNumber:I

    return v0
.end method

.method public final getParent()Lcom/yanhua/femv2/xml/xml/XMLNode;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateParent:Lcom/yanhua/femv2/xml/xml/XMLNode;

    return-object v0
.end method

.method public final getValue()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateValue:Ljava/lang/String;

    return-object v0
.end method

.method public final setAttr(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateAttr:Ljava/lang/String;

    return-void
.end method

.method public final setChild(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            ">;)V"
        }
    .end annotation

    .line 25
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateChild:Ljava/util/ArrayList;

    return-void
.end method

.method public final setMark(Ljava/lang/String;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateMark:Ljava/lang/String;

    return-void
.end method

.method public final setN(Z)V
    .locals 0

    .line 75
    iput-boolean p1, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateN:Z

    return-void
.end method

.method public final setNumber(I)V
    .locals 0

    .line 35
    iput p1, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateNumber:I

    return-void
.end method

.method public final setParent(Lcom/yanhua/femv2/xml/xml/XMLNode;)V
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateParent:Lcom/yanhua/femv2/xml/xml/XMLNode;

    return-void
.end method

.method public final setValue(Ljava/lang/String;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLNode;->privateValue:Ljava/lang/String;

    return-void
.end method
