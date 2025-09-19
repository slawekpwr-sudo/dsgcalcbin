.class public Lorg/apache/tools/ant/types/PropertySet;
.super Lorg/apache/tools/ant/types/DataType;
.source "PropertySet.java"

# interfaces
.implements Lorg/apache/tools/ant/types/ResourceCollection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/PropertySet$BuiltinPropertySetName;,
        Lorg/apache/tools/ant/types/PropertySet$PropertyRef;
    }
.end annotation


# static fields
.field static synthetic class$org$apache$tools$ant$types$PropertySet:Ljava/lang/Class;


# instance fields
.field private cachedNames:Ljava/util/Set;

.field private dynamic:Z

.field private mapper:Lorg/apache/tools/ant/types/Mapper;

.field private negate:Z

.field private noAttributeSet:Z

.field private ptyRefs:Ljava/util/Vector;

.field private setRefs:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/PropertySet;->dynamic:Z

    const/4 v1, 0x0

    .line 46
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/PropertySet;->negate:Z

    .line 48
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/types/PropertySet;->ptyRefs:Ljava/util/Vector;

    .line 49
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/types/PropertySet;->setRefs:Ljava/util/Vector;

    .line 433
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/PropertySet;->noAttributeSet:Z

    return-void
.end method

.method private addPropertyNames(Ljava/util/Set;Ljava/util/Hashtable;)V
    .locals 5

    .line 347
    iget-object v0, p0, Lorg/apache/tools/ant/types/PropertySet;->ptyRefs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 348
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;

    .line 349
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$000(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 350
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$000(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 351
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$000(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 353
    :cond_1
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$100(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 354
    invoke-virtual {p2}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 355
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 356
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$100(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 357
    invoke-interface {p1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 360
    :cond_3
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$200(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 361
    new-instance v2, Lorg/apache/tools/ant/util/regexp/RegexpMatcherFactory;

    invoke-direct {v2}, Lorg/apache/tools/ant/util/regexp/RegexpMatcherFactory;-><init>()V

    .line 362
    invoke-virtual {v2}, Lorg/apache/tools/ant/util/regexp/RegexpMatcherFactory;->newRegexpMatcher()Lorg/apache/tools/ant/util/regexp/RegexpMatcher;

    move-result-object v2

    .line 363
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$200(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/apache/tools/ant/util/regexp/RegexpMatcher;->setPattern(Ljava/lang/String;)V

    .line 364
    invoke-virtual {p2}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 365
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 366
    invoke-interface {v2, v3}, Lorg/apache/tools/ant/util/regexp/RegexpMatcher;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 367
    invoke-interface {p1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 370
    :cond_5
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$300(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9

    .line 372
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$300(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "all"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 373
    invoke-virtual {p2}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_0

    .line 374
    :cond_6
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$300(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "system"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 375
    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Properties;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_0

    .line 376
    :cond_7
    invoke-static {v1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->access$300(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "commandline"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 378
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/Project;->getUserProperties()Ljava/util/Hashtable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_0

    .line 380
    :cond_8
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "Impossible: Invalid builtin attribute!"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 384
    :cond_9
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "Impossible: Invalid PropertyRef!"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a
    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 395
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getAllSystemProperties()Ljava/util/Hashtable;
    .locals 4

    .line 265
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    .line 266
    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Properties;->propertyNames()Ljava/util/Enumeration;

    move-result-object v1

    .line 267
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 268
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 269
    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/util/FileNameMapper;)V
    .locals 1

    .line 215
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->createMapper()Lorg/apache/tools/ant/types/Mapper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Mapper;->add(Lorg/apache/tools/ant/util/FileNameMapper;)V

    return-void
.end method

.method public addPropertyref(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)V
    .locals 1

    .line 183
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->assertNotReference()V

    .line 184
    iget-object v0, p0, Lorg/apache/tools/ant/types/PropertySet;->ptyRefs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addPropertyset(Lorg/apache/tools/ant/types/PropertySet;)V
    .locals 1

    .line 192
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->assertNotReference()V

    .line 193
    iget-object v0, p0, Lorg/apache/tools/ant/types/PropertySet;->setRefs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public appendBuiltin(Lorg/apache/tools/ant/types/PropertySet$BuiltinPropertySetName;)V
    .locals 1

    .line 158
    new-instance v0, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;-><init>()V

    .line 159
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->setBuiltin(Lorg/apache/tools/ant/types/PropertySet$BuiltinPropertySetName;)V

    .line 160
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/PropertySet;->addPropertyref(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)V

    return-void
.end method

.method public appendName(Ljava/lang/String;)V
    .locals 1

    .line 128
    new-instance v0, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;-><init>()V

    .line 129
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->setName(Ljava/lang/String;)V

    .line 130
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/PropertySet;->addPropertyref(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)V

    return-void
.end method

.method public appendPrefix(Ljava/lang/String;)V
    .locals 1

    .line 148
    new-instance v0, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;-><init>()V

    .line 149
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->setPrefix(Ljava/lang/String;)V

    .line 150
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/PropertySet;->addPropertyref(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)V

    return-void
.end method

.method public appendRegex(Ljava/lang/String;)V
    .locals 1

    .line 138
    new-instance v0, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;-><init>()V

    .line 139
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/PropertySet$PropertyRef;->setRegex(Ljava/lang/String;)V

    .line 140
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/PropertySet;->addPropertyref(Lorg/apache/tools/ant/types/PropertySet$PropertyRef;)V

    return-void
.end method

.method protected final assertNotReference()V
    .locals 1

    .line 423
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->isReference()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 426
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/PropertySet;->noAttributeSet:Z

    return-void

    .line 424
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0
.end method

.method public createMapper()Lorg/apache/tools/ant/types/Mapper;
    .locals 2

    .line 201
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->assertNotReference()V

    .line 202
    iget-object v0, p0, Lorg/apache/tools/ant/types/PropertySet;->mapper:Lorg/apache/tools/ant/types/Mapper;

    if-nez v0, :cond_0

    .line 205
    new-instance v0, Lorg/apache/tools/ant/types/Mapper;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Mapper;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/PropertySet;->mapper:Lorg/apache/tools/ant/types/Mapper;

    .line 206
    iget-object v0, p0, Lorg/apache/tools/ant/types/PropertySet;->mapper:Lorg/apache/tools/ant/types/Mapper;

    return-object v0

    .line 203
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Too many <mapper>s!"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDynamic()Z
    .locals 1

    .line 248
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getRef()Lorg/apache/tools/ant/types/PropertySet;

    move-result-object v0

    iget-boolean v0, v0, Lorg/apache/tools/ant/types/PropertySet;->dynamic:Z

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/PropertySet;->dynamic:Z

    :goto_0
    return v0
.end method

.method public getMapper()Lorg/apache/tools/ant/types/Mapper;
    .locals 1

    .line 256
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getRef()Lorg/apache/tools/ant/types/PropertySet;

    move-result-object v0

    iget-object v0, v0, Lorg/apache/tools/ant/types/PropertySet;->mapper:Lorg/apache/tools/ant/types/Mapper;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/PropertySet;->mapper:Lorg/apache/tools/ant/types/Mapper;

    :goto_0
    return-object v0
.end method

.method public getProperties()Ljava/util/Properties;
    .locals 7

    .line 279
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 280
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getRef()Lorg/apache/tools/ant/types/PropertySet;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/PropertySet;->getProperties()Ljava/util/Properties;

    move-result-object v0

    return-object v0

    .line 283
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    if-nez v0, :cond_1

    .line 284
    invoke-direct {p0}, Lorg/apache/tools/ant/types/PropertySet;->getAllSystemProperties()Ljava/util/Hashtable;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getProperties()Ljava/util/Hashtable;

    move-result-object v0

    .line 288
    :goto_0
    iget-object v1, p0, Lorg/apache/tools/ant/types/PropertySet;->setRefs:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 289
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/types/PropertySet;

    .line 290
    invoke-virtual {v2}, Lorg/apache/tools/ant/types/PropertySet;->getProperties()Ljava/util/Properties;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/Hashtable;->putAll(Ljava/util/Map;)V

    goto :goto_1

    .line 293
    :cond_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getDynamic()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lorg/apache/tools/ant/types/PropertySet;->cachedNames:Ljava/util/Set;

    if-nez v1, :cond_6

    .line 294
    :cond_3
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 295
    invoke-direct {p0, v1, v0}, Lorg/apache/tools/ant/types/PropertySet;->addPropertyNames(Ljava/util/Set;Ljava/util/Hashtable;)V

    .line 297
    iget-object v2, p0, Lorg/apache/tools/ant/types/PropertySet;->setRefs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 298
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/types/PropertySet;

    .line 299
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/PropertySet;->getProperties()Ljava/util/Properties;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Properties;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 301
    :cond_4
    iget-boolean v2, p0, Lorg/apache/tools/ant/types/PropertySet;->negate:Z

    if-eqz v2, :cond_5

    .line 303
    new-instance v2, Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 304
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->removeAll(Ljava/util/Collection;)Z

    move-object v1, v2

    .line 307
    :cond_5
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getDynamic()Z

    move-result v2

    if-nez v2, :cond_6

    .line 308
    iput-object v1, p0, Lorg/apache/tools/ant/types/PropertySet;->cachedNames:Ljava/util/Set;

    :cond_6
    const/4 v2, 0x0

    .line 314
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getMapper()Lorg/apache/tools/ant/types/Mapper;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 316
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Mapper;->getImplementation()Lorg/apache/tools/ant/util/FileNameMapper;

    move-result-object v2

    .line 318
    :cond_7
    new-instance v3, Ljava/util/Properties;

    invoke-direct {v3}, Ljava/util/Properties;-><init>()V

    .line 320
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 321
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 322
    invoke-virtual {v0, v4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_8

    if-eqz v2, :cond_9

    .line 328
    invoke-interface {v2, v4}, Lorg/apache/tools/ant/util/FileNameMapper;->mapFileName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_9

    const/4 v4, 0x0

    .line 330
    aget-object v4, v6, v4

    .line 333
    :cond_9
    invoke-virtual {v3, v4, v5}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_3

    :cond_a
    return-object v3
.end method

.method protected getRef()Lorg/apache/tools/ant/types/PropertySet;
    .locals 2

    .line 395
    sget-object v0, Lorg/apache/tools/ant/types/PropertySet;->class$org$apache$tools$ant$types$PropertySet:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.apache.tools.ant.types.PropertySet"

    invoke-static {v0}, Lorg/apache/tools/ant/types/PropertySet;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/PropertySet;->class$org$apache$tools$ant$types$PropertySet:Ljava/lang/Class;

    :cond_0
    const-string v1, "propertyset"

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/types/PropertySet;->getCheckedRef(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/PropertySet;

    return-object v0
.end method

.method public isFilesystemOnly()Z
    .locals 1

    .line 503
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getRef()Lorg/apache/tools/ant/types/PropertySet;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/PropertySet;->isFilesystemOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2

    .line 476
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getProperties()Ljava/util/Properties;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Properties;->propertyNames()Ljava/util/Enumeration;

    move-result-object v0

    .line 477
    new-instance v1, Lorg/apache/tools/ant/types/PropertySet$1;

    invoke-direct {v1, p0, v0}, Lorg/apache/tools/ant/types/PropertySet$1;-><init>(Lorg/apache/tools/ant/types/PropertySet;Ljava/util/Enumeration;)V

    return-object v1
.end method

.method public setDynamic(Z)V
    .locals 0

    .line 228
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->assertNotReference()V

    .line 229
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/PropertySet;->dynamic:Z

    return-void
.end method

.method public setMapper(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 170
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->createMapper()Lorg/apache/tools/ant/types/Mapper;

    move-result-object v0

    .line 171
    new-instance v1, Lorg/apache/tools/ant/types/Mapper$MapperType;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/Mapper$MapperType;-><init>()V

    .line 172
    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/types/Mapper$MapperType;->setValue(Ljava/lang/String;)V

    .line 173
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Mapper;->setType(Lorg/apache/tools/ant/types/Mapper$MapperType;)V

    .line 174
    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/types/Mapper;->setFrom(Ljava/lang/String;)V

    .line 175
    invoke-virtual {v0, p3}, Lorg/apache/tools/ant/types/Mapper;->setTo(Ljava/lang/String;)V

    return-void
.end method

.method public setNegate(Z)V
    .locals 0

    .line 239
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->assertNotReference()V

    .line 240
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/PropertySet;->negate:Z

    return-void
.end method

.method public final setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 406
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/PropertySet;->noAttributeSet:Z

    if-eqz v0, :cond_0

    .line 409
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/DataType;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 407
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public size()I
    .locals 1

    .line 495
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getRef()Lorg/apache/tools/ant/types/PropertySet;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/PropertySet;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getProperties()Ljava/util/Properties;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Properties;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 456
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 457
    new-instance v1, Ljava/util/TreeMap;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/PropertySet;->getProperties()Ljava/util/Properties;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V

    .line 458
    invoke-virtual {v1}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 459
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 460
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, ", "

    .line 461
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 463
    :cond_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "="

    .line 464
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 465
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 467
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
