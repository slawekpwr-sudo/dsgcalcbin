.class public Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;
.super Ljava/lang/Object;
.source "FacadeTaskHelper.java"


# instance fields
.field private args:Ljava/util/Vector;

.field private defaultValue:Ljava/lang/String;

.field private magicValue:Ljava/lang/String;

.field private userChoice:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->args:Ljava/util/Vector;

    .line 69
    iput-object p1, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->defaultValue:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->magicValue:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addImplementationArgument(Lorg/apache/tools/ant/util/facade/ImplementationSpecificArgument;)V
    .locals 1

    .line 112
    iget-object v0, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->args:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public getArgs()[Ljava/lang/String;
    .locals 5

    .line 121
    new-instance v0, Ljava/util/Vector;

    iget-object v1, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->args:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    .line 122
    iget-object v1, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->args:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 123
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/util/facade/ImplementationSpecificArgument;

    .line 125
    invoke-virtual {p0}, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->getImplementation()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/util/facade/ImplementationSpecificArgument;->getParts(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 126
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_0

    .line 127
    aget-object v4, v2, v3

    invoke-virtual {v0, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 130
    :cond_1
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 131
    invoke-virtual {v0, v1}, Ljava/util/Vector;->copyInto([Ljava/lang/Object;)V

    return-object v1
.end method

.method public getExplicitChoice()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->userChoice:Ljava/lang/String;

    return-object v0
.end method

.method public getImplementation()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->userChoice:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->magicValue:Ljava/lang/String;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->defaultValue:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public hasBeenSet()Z
    .locals 1

    .line 142
    iget-object v0, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->userChoice:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->magicValue:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public setImplementation(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->userChoice:Ljava/lang/String;

    return-void
.end method

.method public setMagicValue(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->magicValue:Ljava/lang/String;

    return-void
.end method
