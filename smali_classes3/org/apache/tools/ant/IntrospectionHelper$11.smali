.class Lorg/apache/tools/ant/IntrospectionHelper$11;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# instance fields
.field private final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field private final synthetic val$finalConstructor:Ljava/lang/reflect/Constructor;

.field private final synthetic val$finalIncludeProject:Z

.field private final synthetic val$m:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;ZLjava/lang/reflect/Constructor;Ljava/lang/reflect/Method;)V
    .locals 0

    .line 1062
    invoke-direct {p0, p2}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;)V

    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$11;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-boolean p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$11;->val$finalIncludeProject:Z

    iput-object p4, p0, Lorg/apache/tools/ant/IntrospectionHelper$11;->val$finalConstructor:Ljava/lang/reflect/Constructor;

    iput-object p5, p0, Lorg/apache/tools/ant/IntrospectionHelper$11;->val$m:Ljava/lang/reflect/Method;

    return-void
.end method


# virtual methods
.method public set(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;,
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1066
    :try_start_0
    iget-boolean v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$11;->val$finalIncludeProject:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    aput-object p3, v0, v2

    goto :goto_0

    :cond_0
    new-array v0, v2, [Ljava/lang/Object;

    aput-object p3, v0, v1

    .line 1069
    :goto_0
    iget-object p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$11;->val$finalConstructor:Ljava/lang/reflect/Constructor;

    invoke-virtual {p3, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-eqz p1, :cond_1

    .line 1071
    invoke-virtual {p1, p3}, Lorg/apache/tools/ant/Project;->setProjectReference(Ljava/lang/Object;)V

    .line 1073
    :cond_1
    iget-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$11;->val$m:Ljava/lang/reflect/Method;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p3, v0, v1

    invoke-virtual {p1, p2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1075
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
