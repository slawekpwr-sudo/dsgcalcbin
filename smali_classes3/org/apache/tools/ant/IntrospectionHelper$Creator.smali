.class public final Lorg/apache/tools/ant/IntrospectionHelper$Creator;
.super Ljava/lang/Object;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/IntrospectionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Creator"
.end annotation


# instance fields
.field private nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

.field private nestedObject:Ljava/lang/Object;

.field private parent:Ljava/lang/Object;

.field private polyType:Ljava/lang/String;

.field private project:Lorg/apache/tools/ant/Project;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;)V
    .locals 0

    .line 1136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1137
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->project:Lorg/apache/tools/ant/Project;

    .line 1138
    iput-object p2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->parent:Ljava/lang/Object;

    .line 1139
    iput-object p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;Lorg/apache/tools/ant/IntrospectionHelper$1;)V
    .locals 0

    .line 1116
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$Creator;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;)V

    return-void
.end method


# virtual methods
.method public create()Ljava/lang/Object;
    .locals 4

    .line 1157
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 1158
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    invoke-virtual {v0}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->isPolyMorphic()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1162
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->project:Lorg/apache/tools/ant/Project;

    invoke-static {v0}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object v0

    .line 1163
    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/ComponentHelper;->createComponent(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;

    .line 1164
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1165
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Unable to create object of type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1159
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Not allowed to use the polymorphic form for this element"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1169
    :cond_2
    :goto_0
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->project:Lorg/apache/tools/ant/Project;

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->parent:Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2, v3}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->create(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;

    .line 1170
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->project:Lorg/apache/tools/ant/Project;

    if-eqz v0, :cond_3

    .line 1171
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->project:Lorg/apache/tools/ant/Project;

    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->setProjectReference(Ljava/lang/Object;)V

    .line 1173
    :cond_3
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 1184
    invoke-static {v0}, Lorg/apache/tools/ant/IntrospectionHelper;->access$300(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0

    :catch_1
    move-exception v0

    .line 1179
    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    if-nez v1, :cond_4

    .line 1180
    throw v0

    .line 1182
    :cond_4
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Invalid type used "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_2
    move-exception v0

    .line 1177
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_3
    move-exception v0

    .line 1175
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getRealObject()Ljava/lang/Object;
    .locals 1

    .line 1192
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    invoke-virtual {v0}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->getRealObject()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public setPolyType(Ljava/lang/String;)V
    .locals 0

    .line 1148
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    return-void
.end method

.method public store()V
    .locals 3

    .line 1201
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->parent:Ljava/lang/Object;

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->store(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1212
    invoke-static {v0}, Lorg/apache/tools/ant/IntrospectionHelper;->access$300(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0

    :catch_1
    move-exception v0

    .line 1207
    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 1208
    throw v0

    .line 1210
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Invalid type used "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_2
    move-exception v0

    .line 1205
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_3
    move-exception v0

    .line 1203
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
