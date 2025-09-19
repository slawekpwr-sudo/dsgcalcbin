.class public Lcom/yanhua/femv2/javascript/JavascriptMaker;
.super Ljava/lang/Object;
.source "JavascriptMaker.java"


# instance fields
.field private builder:Ljava/lang/StringBuilder;

.field private hasParameter:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->builder:Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    .line 8
    iput-boolean v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->hasParameter:Z

    .line 11
    iget-object v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->builder:Ljava/lang/StringBuilder;

    const-string v1, "javascript:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public build()Ljava/lang/String;
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->builder:Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->builder:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public function(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->builder:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    iget-object p1, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->builder:Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public parameter(I)Lcom/yanhua/femv2/javascript/JavascriptMaker;
    .locals 3

    .line 36
    iget-boolean v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->hasParameter:Z

    if-eqz v0, :cond_0

    .line 37
    iget-object v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->builder:Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 39
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v2

    const-string p1, "\'%s\'"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 40
    iget-object v1, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->builder:Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    iput-boolean v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->hasParameter:Z

    return-object p0
.end method

.method public parameter(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;
    .locals 3

    if-eqz p1, :cond_1

    .line 23
    iget-boolean v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->hasParameter:Z

    if-eqz v0, :cond_0

    .line 24
    iget-object v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->builder:Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "\'%s\'"

    .line 26
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 27
    iget-object v1, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->builder:Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    iput-boolean v0, p0, Lcom/yanhua/femv2/javascript/JavascriptMaker;->hasParameter:Z

    :cond_1
    return-object p0
.end method
