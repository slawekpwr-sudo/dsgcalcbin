.class public Lorg/apache/tools/ant/UnknownElement;
.super Lorg/apache/tools/ant/Task;
.source "UnknownElement.java"


# instance fields
.field private children:Ljava/util/List;

.field private elementName:Ljava/lang/String;

.field private namespace:Ljava/lang/String;

.field private presetDefed:Z

.field private qname:Ljava/lang/String;

.field private realThing:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 73
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const-string v0, ""

    .line 47
    iput-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->namespace:Ljava/lang/String;

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Lorg/apache/tools/ant/UnknownElement;->presetDefed:Z

    .line 74
    iput-object p1, p0, Lorg/apache/tools/ant/UnknownElement;->elementName:Ljava/lang/String;

    return-void
.end method

.method private static equalsString(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    if-nez p0, :cond_1

    if-nez p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_0

    .line 632
    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method private handleChild(Ljava/lang/String;Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/Object;Lorg/apache/tools/ant/UnknownElement;Lorg/apache/tools/ant/RuntimeConfigurable;)Z
    .locals 8

    .line 543
    invoke-virtual {p4}, Lorg/apache/tools/ant/UnknownElement;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4}, Lorg/apache/tools/ant/UnknownElement;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/apache/tools/ant/ProjectHelper;->genComponentName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 545
    invoke-virtual {p2, p1, v0}, Lorg/apache/tools/ant/IntrospectionHelper;->supportsNestedElement(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 546
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    move-object v2, p2

    move-object v4, p1

    move-object v5, p3

    move-object v6, v0

    move-object v7, p4

    invoke-virtual/range {v2 .. v7}, Lorg/apache/tools/ant/IntrospectionHelper;->getElementCreator(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Lorg/apache/tools/ant/UnknownElement;)Lorg/apache/tools/ant/IntrospectionHelper$Creator;

    move-result-object p1

    .line 549
    invoke-virtual {p5}, Lorg/apache/tools/ant/RuntimeConfigurable;->getPolyType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->setPolyType(Ljava/lang/String;)V

    .line 550
    invoke-virtual {p1}, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->create()Ljava/lang/Object;

    move-result-object p2

    .line 551
    instance-of p3, p2, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    if-eqz p3, :cond_0

    .line 552
    check-cast p2, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    .line 554
    invoke-virtual {p1}, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->getRealObject()Ljava/lang/Object;

    move-result-object p3

    .line 555
    invoke-virtual {p2}, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->getPreSets()Lorg/apache/tools/ant/UnknownElement;

    move-result-object p2

    invoke-virtual {p4, p2}, Lorg/apache/tools/ant/UnknownElement;->applyPreSet(Lorg/apache/tools/ant/UnknownElement;)V

    move-object p2, p3

    .line 557
    :cond_0
    invoke-virtual {p5, p1}, Lorg/apache/tools/ant/RuntimeConfigurable;->setCreator(Lorg/apache/tools/ant/IntrospectionHelper$Creator;)V

    .line 558
    invoke-virtual {p5, p2}, Lorg/apache/tools/ant/RuntimeConfigurable;->setProxy(Ljava/lang/Object;)V

    .line 559
    instance-of p3, p2, Lorg/apache/tools/ant/Task;

    if-eqz p3, :cond_1

    .line 560
    move-object p3, p2

    check-cast p3, Lorg/apache/tools/ant/Task;

    .line 561
    invoke-virtual {p3, p5}, Lorg/apache/tools/ant/Task;->setRuntimeConfigurableWrapper(Lorg/apache/tools/ant/RuntimeConfigurable;)V

    .line 562
    invoke-virtual {p3, v0}, Lorg/apache/tools/ant/Task;->setTaskName(Ljava/lang/String;)V

    .line 563
    invoke-virtual {p3, v0}, Lorg/apache/tools/ant/Task;->setTaskType(Ljava/lang/String;)V

    .line 565
    :cond_1
    instance-of p3, p2, Lorg/apache/tools/ant/ProjectComponent;

    if-eqz p3, :cond_2

    .line 566
    move-object p3, p2

    check-cast p3, Lorg/apache/tools/ant/ProjectComponent;

    invoke-virtual {p4}, Lorg/apache/tools/ant/UnknownElement;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v0

    invoke-virtual {p3, v0}, Lorg/apache/tools/ant/ProjectComponent;->setLocation(Lorg/apache/tools/ant/Location;)V

    .line 568
    :cond_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p3

    invoke-virtual {p5, p3}, Lorg/apache/tools/ant/RuntimeConfigurable;->maybeConfigure(Lorg/apache/tools/ant/Project;)V

    .line 569
    invoke-virtual {p4, p2, p5}, Lorg/apache/tools/ant/UnknownElement;->handleChildren(Ljava/lang/Object;Lorg/apache/tools/ant/RuntimeConfigurable;)V

    .line 570
    invoke-virtual {p1}, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->store()V

    const/4 p1, 0x1

    return p1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public addChild(Lorg/apache/tools/ant/UnknownElement;)V
    .locals 1

    .line 308
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    if-nez v0, :cond_0

    .line 309
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    .line 311
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public applyPreSet(Lorg/apache/tools/ant/UnknownElement;)V
    .locals 2

    .line 384
    iget-boolean v0, p0, Lorg/apache/tools/ant/UnknownElement;->presetDefed:Z

    if-eqz v0, :cond_0

    return-void

    .line 388
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v0

    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/RuntimeConfigurable;->applyPreSet(Lorg/apache/tools/ant/RuntimeConfigurable;)V

    .line 389
    iget-object v0, p1, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 390
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 391
    iget-object p1, p1, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 392
    iget-object p1, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 393
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 395
    :cond_1
    iput-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    :cond_2
    const/4 p1, 0x1

    .line 397
    iput-boolean p1, p0, Lorg/apache/tools/ant/UnknownElement;->presetDefed:Z

    return-void
.end method

.method public configure(Ljava/lang/Object;)V
    .locals 2

    .line 170
    iput-object p1, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    .line 172
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object p1

    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/RuntimeConfigurable;->setProxy(Ljava/lang/Object;)V

    .line 174
    iget-object p1, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    instance-of v0, p1, Lorg/apache/tools/ant/Task;

    if-eqz v0, :cond_0

    .line 175
    check-cast p1, Lorg/apache/tools/ant/Task;

    .line 177
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Task;->setRuntimeConfigurableWrapper(Lorg/apache/tools/ant/RuntimeConfigurable;)V

    .line 182
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/RuntimeConfigurable;->getId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 183
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    check-cast v1, Lorg/apache/tools/ant/Task;

    invoke-virtual {v0, p0, v1}, Lorg/apache/tools/ant/Target;->replaceChild(Lorg/apache/tools/ant/Task;Lorg/apache/tools/ant/Task;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 193
    invoke-virtual {p1}, Lorg/apache/tools/ant/Task;->maybeConfigure()V

    goto :goto_1

    .line 195
    :cond_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/RuntimeConfigurable;->maybeConfigure(Lorg/apache/tools/ant/Project;)V

    .line 198
    :goto_1
    iget-object p1, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/UnknownElement;->handleChildren(Ljava/lang/Object;Lorg/apache/tools/ant/RuntimeConfigurable;)V

    return-void
.end method

.method public copy(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/UnknownElement;
    .locals 5

    .line 641
    new-instance v0, Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/UnknownElement;-><init>(Ljava/lang/String;)V

    .line 642
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getNamespace()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/UnknownElement;->setNamespace(Ljava/lang/String;)V

    .line 643
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/UnknownElement;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 644
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getQName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/UnknownElement;->setQName(Ljava/lang/String;)V

    .line 645
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getTaskType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/UnknownElement;->setTaskType(Ljava/lang/String;)V

    .line 646
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/UnknownElement;->setTaskName(Ljava/lang/String;)V

    .line 647
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/UnknownElement;->setLocation(Lorg/apache/tools/ant/Location;)V

    .line 648
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object v1

    if-nez v1, :cond_0

    .line 649
    new-instance v1, Lorg/apache/tools/ant/Target;

    invoke-direct {v1}, Lorg/apache/tools/ant/Target;-><init>()V

    .line 650
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/Target;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 651
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/UnknownElement;->setOwningTarget(Lorg/apache/tools/ant/Target;)V

    goto :goto_0

    .line 653
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/UnknownElement;->setOwningTarget(Lorg/apache/tools/ant/Target;)V

    .line 655
    :goto_0
    new-instance v1, Lorg/apache/tools/ant/RuntimeConfigurable;

    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getTaskName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/RuntimeConfigurable;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    .line 657
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/RuntimeConfigurable;->getPolyType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/RuntimeConfigurable;->setPolyType(Ljava/lang/String;)V

    .line 658
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/RuntimeConfigurable;->getAttributeMap()Ljava/util/Hashtable;

    move-result-object v2

    .line 659
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 660
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 661
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v4, v3}, Lorg/apache/tools/ant/RuntimeConfigurable;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 664
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/RuntimeConfigurable;->getText()Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/RuntimeConfigurable;->addText(Ljava/lang/String;)V

    .line 666
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/RuntimeConfigurable;->getChildren()Ljava/util/Enumeration;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 667
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/RuntimeConfigurable;

    .line 668
    invoke-virtual {v3}, Lorg/apache/tools/ant/RuntimeConfigurable;->getProxy()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/UnknownElement;

    .line 669
    invoke-virtual {v3, p1}, Lorg/apache/tools/ant/UnknownElement;->copy(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/UnknownElement;

    move-result-object v3

    .line 670
    invoke-virtual {v3}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/apache/tools/ant/RuntimeConfigurable;->addChild(Lorg/apache/tools/ant/RuntimeConfigurable;)V

    .line 671
    invoke-virtual {v0, v3}, Lorg/apache/tools/ant/UnknownElement;->addChild(Lorg/apache/tools/ant/UnknownElement;)V

    goto :goto_2

    :cond_2
    return-object v0
.end method

.method public execute()V
    .locals 3

    .line 280
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    .line 287
    :try_start_0
    instance-of v2, v0, Lorg/apache/tools/ant/Task;

    if-eqz v2, :cond_0

    .line 288
    check-cast v0, Lorg/apache/tools/ant/Task;

    invoke-virtual {v0}, Lorg/apache/tools/ant/Task;->execute()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 295
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/RuntimeConfigurable;->getId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 296
    iput-object v1, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    .line 297
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/RuntimeConfigurable;->setProxy(Ljava/lang/Object;)V

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    .line 295
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/RuntimeConfigurable;->getId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    .line 296
    iput-object v1, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    .line 297
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/apache/tools/ant/RuntimeConfigurable;->setProxy(Ljava/lang/Object;)V

    :cond_2
    throw v0

    .line 283
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Could not create task of type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/UnknownElement;->elementName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public getChildren()Ljava/util/List;
    .locals 1

    .line 81
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    return-object v0
.end method

.method protected getComponentName()Ljava/lang/String;
    .locals 2

    .line 372
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/apache/tools/ant/ProjectHelper;->genComponentName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->namespace:Ljava/lang/String;

    return-object v0
.end method

.method protected getNotFoundException(Ljava/lang/String;Ljava/lang/String;)Lorg/apache/tools/ant/BuildException;
    .locals 1

    .line 482
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object v0

    .line 483
    invoke-virtual {v0, p2, p1}, Lorg/apache/tools/ant/ComponentHelper;->diagnoseCreationFailure(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 484
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    return-object p2
.end method

.method public getQName()Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->qname:Ljava/lang/String;

    return-object v0
.end method

.method public getRealThing()Ljava/lang/Object;
    .locals 1

    .line 520
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->elementName:Ljava/lang/String;

    return-object v0
.end method

.method public getTask()Lorg/apache/tools/ant/Task;
    .locals 2

    .line 506
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    instance-of v1, v0, Lorg/apache/tools/ant/Task;

    if-eqz v1, :cond_0

    .line 507
    check-cast v0, Lorg/apache/tools/ant/Task;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTaskName()Ljava/lang/String;
    .locals 2

    .line 494
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    if-eqz v0, :cond_1

    instance-of v1, v0, Lorg/apache/tools/ant/Task;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    check-cast v0, Lorg/apache/tools/ant/Task;

    invoke-virtual {v0}, Lorg/apache/tools/ant/Task;->getTaskName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    :goto_0
    invoke-super {p0}, Lorg/apache/tools/ant/Task;->getTaskName()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method public getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;
    .locals 1

    .line 145
    invoke-super {p0}, Lorg/apache/tools/ant/Task;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v0

    return-object v0
.end method

.method protected handleChildren(Ljava/lang/Object;Lorg/apache/tools/ant/RuntimeConfigurable;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 331
    instance-of v0, p1, Lorg/apache/tools/ant/TypeAdapter;

    if-eqz v0, :cond_0

    .line 332
    check-cast p1, Lorg/apache/tools/ant/TypeAdapter;

    invoke-interface {p1}, Lorg/apache/tools/ant/TypeAdapter;->getProxy()Ljava/lang/Object;

    move-result-object p1

    .line 335
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getNamespace()Ljava/lang/String;

    move-result-object v6

    .line 336
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 337
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-static {v1, v0}, Lorg/apache/tools/ant/IntrospectionHelper;->getHelper(Lorg/apache/tools/ant/Project;Ljava/lang/Class;)Lorg/apache/tools/ant/IntrospectionHelper;

    move-result-object v7

    .line 340
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    if-eqz v0, :cond_3

    .line 341
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v0, 0x0

    const/4 v9, 0x0

    .line 342
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 343
    invoke-virtual {p2, v9}, Lorg/apache/tools/ant/RuntimeConfigurable;->getChild(I)Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v5

    .line 344
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lorg/apache/tools/ant/UnknownElement;

    move-object v0, p0

    move-object v1, v6

    move-object v2, v7

    move-object v3, p1

    move-object v4, v10

    .line 346
    :try_start_0
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/UnknownElement;->handleChild(Ljava/lang/String;Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/Object;Lorg/apache/tools/ant/UnknownElement;Lorg/apache/tools/ant/RuntimeConfigurable;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 348
    instance-of v0, p1, Lorg/apache/tools/ant/TaskContainer;

    if-nez v0, :cond_1

    .line 349
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v10}, Lorg/apache/tools/ant/UnknownElement;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v0, p1, v1}, Lorg/apache/tools/ant/IntrospectionHelper;->throwNotSupported(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 354
    :cond_1
    move-object v0, p1

    check-cast v0, Lorg/apache/tools/ant/TaskContainer;

    .line 355
    invoke-interface {v0, v10}, Lorg/apache/tools/ant/TaskContainer;->addTask(Lorg/apache/tools/ant/Task;)V
    :try_end_0
    .catch Lorg/apache/tools/ant/UnsupportedElementException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 359
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p2}, Lorg/apache/tools/ant/RuntimeConfigurable;->getElementTag()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p2, " doesn\'t support the nested \""

    invoke-virtual {v1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/UnsupportedElementException;->getElement()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p2, "\" element."

    invoke-virtual {v1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_3
    return-void
.end method

.method protected handleErrorFlush(Ljava/lang/String;)V
    .locals 2

    .line 268
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    instance-of v1, v0, Lorg/apache/tools/ant/Task;

    if-eqz v1, :cond_0

    .line 269
    check-cast v0, Lorg/apache/tools/ant/Task;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Task;->handleErrorOutput(Ljava/lang/String;)V

    goto :goto_0

    .line 271
    :cond_0
    invoke-super {p0, p1}, Lorg/apache/tools/ant/Task;->handleErrorOutput(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected handleErrorOutput(Ljava/lang/String;)V
    .locals 2

    .line 254
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    instance-of v1, v0, Lorg/apache/tools/ant/Task;

    if-eqz v1, :cond_0

    .line 255
    check-cast v0, Lorg/apache/tools/ant/Task;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Task;->handleErrorOutput(Ljava/lang/String;)V

    goto :goto_0

    .line 257
    :cond_0
    invoke-super {p0, p1}, Lorg/apache/tools/ant/Task;->handleErrorOutput(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected handleFlush(Ljava/lang/String;)V
    .locals 2

    .line 241
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    instance-of v1, v0, Lorg/apache/tools/ant/Task;

    if-eqz v1, :cond_0

    .line 242
    check-cast v0, Lorg/apache/tools/ant/Task;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Task;->handleFlush(Ljava/lang/String;)V

    goto :goto_0

    .line 244
    :cond_0
    invoke-super {p0, p1}, Lorg/apache/tools/ant/Task;->handleFlush(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected handleInput([BII)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    instance-of v1, v0, Lorg/apache/tools/ant/Task;

    if-eqz v1, :cond_0

    .line 229
    check-cast v0, Lorg/apache/tools/ant/Task;

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/tools/ant/Task;->handleInput([BII)I

    move-result p1

    return p1

    .line 231
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lorg/apache/tools/ant/Task;->handleInput([BII)I

    move-result p1

    return p1
.end method

.method protected handleOutput(Ljava/lang/String;)V
    .locals 2

    .line 207
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    instance-of v1, v0, Lorg/apache/tools/ant/Task;

    if-eqz v1, :cond_0

    .line 208
    check-cast v0, Lorg/apache/tools/ant/Task;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Task;->handleOutput(Ljava/lang/String;)V

    goto :goto_0

    .line 210
    :cond_0
    invoke-super {p0, p1}, Lorg/apache/tools/ant/Task;->handleOutput(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected makeObject(Lorg/apache/tools/ant/UnknownElement;Lorg/apache/tools/ant/RuntimeConfigurable;)Ljava/lang/Object;
    .locals 3

    .line 411
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object v0

    .line 413
    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getComponentName()Ljava/lang/String;

    move-result-object v1

    .line 414
    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getNamespace()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v2, v1}, Lorg/apache/tools/ant/ComponentHelper;->createComponent(Lorg/apache/tools/ant/UnknownElement;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 418
    instance-of v2, v0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    if-eqz v2, :cond_2

    .line 419
    check-cast v0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    .line 420
    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->createObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 426
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->getPreSets()Lorg/apache/tools/ant/UnknownElement;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/UnknownElement;->applyPreSet(Lorg/apache/tools/ant/UnknownElement;)V

    .line 427
    instance-of v0, v2, Lorg/apache/tools/ant/Task;

    if-eqz v0, :cond_0

    .line 428
    move-object v0, v2

    check-cast v0, Lorg/apache/tools/ant/Task;

    .line 429
    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getTaskType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Task;->setTaskType(Ljava/lang/String;)V

    .line 430
    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getTaskName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Task;->setTaskName(Ljava/lang/String;)V

    .line 431
    invoke-virtual {v0}, Lorg/apache/tools/ant/Task;->init()V

    :cond_0
    move-object v0, v2

    goto :goto_0

    .line 422
    :cond_1
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string p2, "preset "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->getPreSets()Lorg/apache/tools/ant/UnknownElement;

    move-result-object p2

    invoke-virtual {p2}, Lorg/apache/tools/ant/UnknownElement;->getComponentName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/UnknownElement;->getNotFoundException(Ljava/lang/String;Ljava/lang/String;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1

    .line 434
    :cond_2
    :goto_0
    instance-of p1, v0, Lorg/apache/tools/ant/UnknownElement;

    if-eqz p1, :cond_3

    .line 435
    check-cast v0, Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {v0, v0, p2}, Lorg/apache/tools/ant/UnknownElement;->makeObject(Lorg/apache/tools/ant/UnknownElement;Lorg/apache/tools/ant/RuntimeConfigurable;)Ljava/lang/Object;

    move-result-object v0

    .line 437
    :cond_3
    instance-of p1, v0, Lorg/apache/tools/ant/Task;

    if-eqz p1, :cond_4

    .line 438
    move-object p1, v0

    check-cast p1, Lorg/apache/tools/ant/Task;

    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Task;->setOwningTarget(Lorg/apache/tools/ant/Target;)V

    .line 440
    :cond_4
    instance-of p1, v0, Lorg/apache/tools/ant/ProjectComponent;

    if-eqz p1, :cond_5

    .line 441
    move-object p1, v0

    check-cast p1, Lorg/apache/tools/ant/ProjectComponent;

    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/ProjectComponent;->setLocation(Lorg/apache/tools/ant/Location;)V

    :cond_5
    return-object v0

    :cond_6
    const-string p1, "task or type"

    .line 416
    invoke-virtual {p0, p1, v1}, Lorg/apache/tools/ant/UnknownElement;->getNotFoundException(Ljava/lang/String;Ljava/lang/String;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method protected makeTask(Lorg/apache/tools/ant/UnknownElement;Lorg/apache/tools/ant/RuntimeConfigurable;)Lorg/apache/tools/ant/Task;
    .locals 0

    .line 457
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p2

    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getTag()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/Project;->createTask(Ljava/lang/String;)Lorg/apache/tools/ant/Task;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 460
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Task;->setLocation(Lorg/apache/tools/ant/Location;)V

    .line 462
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Task;->setOwningTarget(Lorg/apache/tools/ant/Target;)V

    .line 463
    invoke-virtual {p1}, Lorg/apache/tools/ant/Task;->init()V

    :cond_0
    return-object p1
.end method

.method public maybeConfigure()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-void

    .line 160
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v0

    invoke-virtual {p0, p0, v0}, Lorg/apache/tools/ant/UnknownElement;->makeObject(Lorg/apache/tools/ant/UnknownElement;Lorg/apache/tools/ant/RuntimeConfigurable;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/UnknownElement;->configure(Ljava/lang/Object;)V

    return-void
.end method

.method public setNamespace(Ljava/lang/String;)V
    .locals 1

    const-string v0, "ant:current"

    .line 112
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 113
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object p1

    .line 115
    invoke-virtual {p1}, Lorg/apache/tools/ant/ComponentHelper;->getCurrentAntlibUri()Ljava/lang/String;

    move-result-object p1

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    .line 117
    :cond_1
    iput-object p1, p0, Lorg/apache/tools/ant/UnknownElement;->namespace:Ljava/lang/String;

    return-void
.end method

.method public setQName(Ljava/lang/String;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lorg/apache/tools/ant/UnknownElement;->qname:Ljava/lang/String;

    return-void
.end method

.method public setRealThing(Ljava/lang/Object;)V
    .locals 0

    .line 529
    iput-object p1, p0, Lorg/apache/tools/ant/UnknownElement;->realThing:Ljava/lang/Object;

    return-void
.end method

.method public similar(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 585
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 588
    :cond_1
    check-cast p1, Lorg/apache/tools/ant/UnknownElement;

    .line 590
    iget-object v1, p0, Lorg/apache/tools/ant/UnknownElement;->elementName:Ljava/lang/String;

    iget-object v2, p1, Lorg/apache/tools/ant/UnknownElement;->elementName:Ljava/lang/String;

    invoke-static {v1, v2}, Lorg/apache/tools/ant/UnknownElement;->equalsString(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 593
    :cond_2
    iget-object v1, p0, Lorg/apache/tools/ant/UnknownElement;->namespace:Ljava/lang/String;

    iget-object v2, p1, Lorg/apache/tools/ant/UnknownElement;->namespace:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 596
    :cond_3
    iget-object v1, p0, Lorg/apache/tools/ant/UnknownElement;->qname:Ljava/lang/String;

    iget-object v2, p1, Lorg/apache/tools/ant/UnknownElement;->qname:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v0

    .line 600
    :cond_4
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/RuntimeConfigurable;->getAttributeMap()Ljava/util/Hashtable;

    move-result-object v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/RuntimeConfigurable;->getAttributeMap()Ljava/util/Hashtable;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Hashtable;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v0

    .line 608
    :cond_5
    invoke-virtual {p0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/RuntimeConfigurable;->getText()Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/RuntimeConfigurable;->getText()Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v0

    .line 613
    :cond_6
    iget-object v1, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    const/4 v2, 0x1

    if-eqz v1, :cond_c

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_7

    goto :goto_1

    .line 616
    :cond_7
    iget-object v1, p1, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    if-nez v1, :cond_8

    return v0

    .line 619
    :cond_8
    iget-object v1, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v3, p1, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-eq v1, v3, :cond_9

    return v0

    :cond_9
    const/4 v1, 0x0

    .line 622
    :goto_0
    iget-object v3, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_b

    .line 623
    iget-object v3, p0, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/UnknownElement;

    .line 624
    iget-object v4, p1, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/UnknownElement;->similar(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    return v0

    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_b
    return v2

    .line 614
    :cond_c
    :goto_1
    iget-object p1, p1, Lorg/apache/tools/ant/UnknownElement;->children:Ljava/util/List;

    if-eqz p1, :cond_d

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_e

    :cond_d
    const/4 v0, 0x1

    :cond_e
    return v0
.end method
