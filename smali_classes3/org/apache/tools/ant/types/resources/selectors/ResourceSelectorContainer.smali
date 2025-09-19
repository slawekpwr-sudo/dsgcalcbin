.class public Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;
.super Lorg/apache/tools/ant/types/DataType;
.source "ResourceSelectorContainer.java"


# instance fields
.field private v:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    .line 35
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->v:Ljava/util/Vector;

    return-void
.end method

.method public constructor <init>([Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V
    .locals 2

    .line 47
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    .line 35
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->v:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 48
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 49
    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->add(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V
    .locals 1

    .line 58
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->isReference()Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p1, :cond_0

    return-void

    .line 64
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->v:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 65
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->setChecked(Z)V

    return-void

    .line 59
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method protected dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 115
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->isReference()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 116
    invoke-super {p0, p1, p2}, Lorg/apache/tools/ant/types/DataType;->dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    goto :goto_1

    .line 118
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->v:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 119
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 120
    instance-of v2, v1, Lorg/apache/tools/ant/types/DataType;

    if-eqz v2, :cond_2

    .line 121
    invoke-virtual {p1, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    check-cast v1, Lorg/apache/tools/ant/types/DataType;

    invoke-static {v1, p1, p2}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->invokeCircularReferenceCheck(Lorg/apache/tools/ant/types/DataType;Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    .line 125
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->setChecked(Z)V

    :goto_1
    return-void
.end method

.method public getSelectors()Ljava/util/Iterator;
    .locals 1

    .line 97
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->getSelectors()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    .line 100
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->dieOnCircularReference()V

    .line 101
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->v:Ljava/util/Vector;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public hasSelectors()Z
    .locals 1

    .line 73
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 74
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->hasSelectors()Z

    move-result v0

    return v0

    .line 76
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->dieOnCircularReference()V

    .line 77
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->v:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public selectorCount()I
    .locals 1

    .line 85
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 86
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->selectorCount()I

    move-result v0

    return v0

    .line 88
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->dieOnCircularReference()V

    .line 89
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/ResourceSelectorContainer;->v:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method
