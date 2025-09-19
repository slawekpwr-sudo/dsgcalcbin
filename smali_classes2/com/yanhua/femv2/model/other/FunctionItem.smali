.class public Lcom/yanhua/femv2/model/other/FunctionItem;
.super Ljava/lang/Object;
.source "FunctionItem.java"


# instance fields
.field private help:Ljava/lang/String;

.field private id:J

.field private imgPath:Ljava/lang/String;

.field private key:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private relationPath:Ljava/lang/String;

.field private relationPath2:Ljava/lang/String;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->name:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->relationPath:Ljava/lang/String;

    .line 24
    iput-object p3, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->relationPath2:Ljava/lang/String;

    .line 25
    iput-object p4, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->imgPath:Ljava/lang/String;

    .line 26
    iput-object p5, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->type:Ljava/lang/String;

    .line 27
    iput-wide p6, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->id:J

    return-void
.end method


# virtual methods
.method public getHelp()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->help:Ljava/lang/String;

    return-object v0
.end method

.method public getId()J
    .locals 2

    .line 47
    iget-wide v0, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->id:J

    return-wide v0
.end method

.method public getImgPath()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->imgPath:Ljava/lang/String;

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getRelationPath()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->relationPath:Ljava/lang/String;

    return-object v0
.end method

.method public getRelationPath2()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->relationPath2:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->type:Ljava/lang/String;

    return-object v0
.end method

.method public setHelp(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->help:Ljava/lang/String;

    return-void
.end method

.method public setId(J)V
    .locals 0

    .line 51
    iput-wide p1, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->id:J

    return-void
.end method

.method public setImgPath(Ljava/lang/String;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->imgPath:Ljava/lang/String;

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->key:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->name:Ljava/lang/String;

    return-void
.end method

.method public setRelationPath(Ljava/lang/String;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->relationPath:Ljava/lang/String;

    return-void
.end method

.method public setRelationPath2(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->relationPath2:Ljava/lang/String;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->type:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 96
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->name:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->imgPath:Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->relationPath:Ljava/lang/String;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/model/other/FunctionItem;->type:Ljava/lang/String;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const-string v2, "Title:%s\nImage:%s\nLink:%s\ntype:%s"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
